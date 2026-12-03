package app;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;
import javafx.application.Platform;
import javafx.geometry.Bounds;
import javafx.scene.Node;
import javafx.scene.control.ListCell;
import javafx.scene.control.ListView;
import javafx.scene.input.KeyCode;
import javafx.scene.input.KeyEvent;
import javafx.scene.input.MouseButton;
import javafx.scene.input.MouseEvent;
import javafx.stage.Popup;
import org.fxmisc.richtext.InlineCssTextArea;

/**
 * Автодополнение кода в духе VS Code.
 *
 * <p>Подсказки берутся из ключевых слов, типов и встроенных функций текущего
 * языка, а также из слов, которые уже встречаются в открытом файле. Поэтому
 * работают и стандартные функции вроде {@code print}, и собственные имена
 * методов/переменных. Список фильтруется по мере ввода.</p>
 *
 * <p>Управление: {@code Enter}/{@code Tab} — вставить, {@code Up}/{@code Down}
 * — выбрать, {@code Esc} — закрыть, {@code Ctrl+Space} — открыть принудительно.</p>
 */
final class CompletionPopup {
    private static final int MIN_AUTO_PREFIX = 2;
    private static final int MAX_ITEMS = 60;
    private static final int VISIBLE_ROWS = 12;
    private static final double ROW_HEIGHT = 24.0;
    private static final double MIN_WIDTH = 220.0;
    private static final double MAX_WIDTH = 420.0;

    private final InlineCssTextArea area;
    private final Supplier<Language> languageSupplier;
    private final BooleanSupplier enabled;
    private final Popup popup = new Popup();
    private final ListView<String> list = new ListView<>();
    private final List<String> visible = new ArrayList<>();

    private boolean suppress;
    private boolean updateScheduled;
    private boolean pendingAutoOpen;
    private boolean typedCharacter;

    private CompletionPopup(InlineCssTextArea area, Supplier<Language> languageSupplier,
                            BooleanSupplier enabled) {
        this.area = area;
        this.languageSupplier = languageSupplier;
        this.enabled = enabled;

        list.getStyleClass().add("completion-list");
        list.getStylesheets().add(Styles.cssUrl(Styles.COMPLETION_CSS));
        list.setFocusTraversable(false);
        list.setFixedCellSize(ROW_HEIGHT);
        list.setPrefWidth(260);
        list.setCellFactory(view -> new ListCell<>() {
            @Override
            protected void updateItem(String item, boolean empty) {
                super.updateItem(item, empty);
                setText(empty ? null : item);
            }
        });
        list.setOnMouseClicked(this::onListMouseClicked);

        popup.getContent().add(list);
        popup.setAutoHide(true);
        popup.setAutoFix(true);
        popup.setHideOnEscape(false);
        popup.setConsumeAutoHidingEvents(false);
    }

    /** Устанавливает автодополнение на редактор. */
    static CompletionPopup install(InlineCssTextArea area,
                                   Supplier<Language> languageSupplier,
                                   BooleanSupplier enabled) {
        CompletionPopup completion = new CompletionPopup(area, languageSupplier, enabled);
        completion.installHandlers();
        return completion;
    }

    private void installHandlers() {
        area.addEventFilter(KeyEvent.KEY_PRESSED, this::onKeyPressed);
        area.addEventFilter(KeyEvent.KEY_TYPED, this::onKeyTyped);
        area.addEventFilter(MouseEvent.MOUSE_PRESSED, event -> {
            if (event.getButton() == MouseButton.PRIMARY) hide();
        });

        area.textProperty().addListener((obs, oldText, newText) -> {
            if (suppress) return;
            boolean allowOpen = typedCharacter;
            typedCharacter = false;
            scheduleUpdate(allowOpen, false);
        });

        area.caretPositionProperty().addListener((obs, oldPosition, newPosition) -> {
            if (popup.isShowing()) scheduleUpdate(false, false);
        });

        area.focusedProperty().addListener((obs, wasFocused, isFocused) -> {
            // Клик по самому списку может на мгновение передать ему фокус.
            // Это не повод закрывать popup до обработки выбора.
            if (!isFocused && !isPopupFocused()) hide();
        });

        popup.setOnAutoHide(event -> {
            visible.clear();
            list.getItems().clear();
        });
    }

    private boolean isPopupFocused() {
        if (!popup.isShowing() || popup.getScene() == null) return false;
        Node focusOwner = popup.getScene().getFocusOwner();
        for (Node node = focusOwner; node != null; node = node.getParent()) {
            if (node == list) return true;
        }
        return false;
    }

    private void onKeyTyped(KeyEvent event) {
        if (event.isConsumed()) return;
        String character = event.getCharacter();
        if (character == null || character.isEmpty()) return;
        if (character.charAt(0) < 0x20) return;
        typedCharacter = true;
        // Если текст по какой-то причине не изменился, флаг не должен
        // «залипнуть» и открыть подсказки при следующей правке.
        Platform.runLater(() -> typedCharacter = false);
    }

    private void onKeyPressed(KeyEvent event) {
        if (event.isConsumed()) return;

        boolean explicit = event.getCode() == KeyCode.SPACE
                && (event.isControlDown() || event.isShortcutDown());
        if (explicit) {
            event.consume();
            update(true, true);
            return;
        }

        if (!popup.isShowing()) return;

        switch (event.getCode()) {
            case ESCAPE:
                hide();
                event.consume();
                return;
            case UP:
                moveSelection(-1);
                event.consume();
                return;
            case DOWN:
                moveSelection(1);
                event.consume();
                return;
            case PAGE_UP:
                moveSelection(-VISIBLE_ROWS);
                event.consume();
                return;
            case PAGE_DOWN:
                moveSelection(VISIBLE_ROWS);
                event.consume();
                return;
            case ENTER:
            case TAB:
                acceptSelected();
                event.consume();
                return;
            case LEFT:
            case RIGHT:
            case HOME:
            case END:
                hide();
                return;
            default:
                // Сочетания вроде Ctrl+V/Ctrl+Z меняют текст или курсор —
                // старый список к ним уже не относится.
                if (event.isShortcutDown() || event.isAltDown()) hide();
        }
    }

    private void onListMouseClicked(MouseEvent event) {
        if (event.getButton() != MouseButton.PRIMARY) return;
        if (!isInsideListCell(event.getTarget())) return;
        String selected = list.getSelectionModel().getSelectedItem();
        if (selected != null) accept(selected);
        event.consume();
    }

    private static boolean isInsideListCell(Object target) {
        if (!(target instanceof Node)) return false;
        for (Node node = (Node) target; node != null; node = node.getParent()) {
            if (node instanceof ListCell<?>) return true;
        }
        return false;
    }

    private void scheduleUpdate(boolean allowOpen, boolean explicit) {
        pendingAutoOpen |= allowOpen || explicit;
        if (updateScheduled) return;
        updateScheduled = true;
        Platform.runLater(() -> {
            updateScheduled = false;
            boolean shouldOpen = pendingAutoOpen;
            pendingAutoOpen = false;
            update(shouldOpen, explicit);
        });
    }

    private void update(boolean allowOpen, boolean explicit) {
        if (suppress) return;
        if (enabled != null && !enabled.getAsBoolean()) {
            hide();
            return;
        }
        if (!area.isFocused()) {
            hide();
            return;
        }
        if (area.getSelection().getLength() > 0) {
            hide();
            return;
        }

        String text = area.getText();
        int caret = area.getCaretPosition();
        int start = wordStart(text, caret);
        String prefix = text.substring(start, caret);

        if (!popup.isShowing() && !explicit && !allowOpen) return;
        if (prefix.isEmpty() && !explicit) {
            hide();
            return;
        }
        // Порог в 2 символа нужен только для автоматического открытия.
        // Уже открытый список (в том числе по Ctrl+Space) продолжает
        // фильтроваться и при одном символе.
        if (!explicit && !popup.isShowing() && prefix.length() < MIN_AUTO_PREFIX) {
            hide();
            return;
        }

        Language language = languageSupplier == null ? Language.PLAIN : languageSupplier.get();
        List<String> suggestions = suggestions(language, text, prefix, MAX_ITEMS);
        if (suggestions.isEmpty()
                || (!explicit && suggestions.size() == 1 && suggestions.get(0).equals(prefix))) {
            hide();
            return;
        }

        showSuggestions(suggestions);
    }

    private void showSuggestions(List<String> suggestions) {
        visible.clear();
        visible.addAll(suggestions);
        list.getItems().setAll(visible);

        int selected = list.getSelectionModel().getSelectedIndex();
        if (selected < 0 || selected >= visible.size()) selected = 0;
        list.getSelectionModel().select(selected);
        list.getFocusModel().focus(selected);
        list.scrollTo(selected);

        int maxLength = 1;
        for (String item : visible) maxLength = Math.max(maxLength, item.length());
        double width = Math.max(MIN_WIDTH, Math.min(MAX_WIDTH, maxLength * 8.0 + 30));
        list.setPrefWidth(width);
        list.setPrefHeight(Math.min(visible.size(), VISIBLE_ROWS) * ROW_HEIGHT + 4);

        if (popup.isShowing()) return;

        Bounds caretBounds = area.getCaretBounds().orElse(null);
        if (caretBounds == null) return;
        Bounds screenBounds = area.localToScreen(caretBounds);
        if (screenBounds == null) return;

        popup.show(area, screenBounds.getMinX(), screenBounds.getMaxY());
        // Фокус остаётся в редакторе: пользователь продолжает печатать,
        // а стрелки/Enter обслуживаются фильтрами выше.
        area.requestFocus();
    }

    private void moveSelection(int delta) {
        int size = visible.size();
        if (size == 0) return;
        int index = list.getSelectionModel().getSelectedIndex();
        if (index < 0) index = 0;
        index = Math.floorMod(index + delta, size);
        list.getSelectionModel().select(index);
        list.getFocusModel().focus(index);
        list.scrollTo(index);
    }

    private void acceptSelected() {
        int index = list.getSelectionModel().getSelectedIndex();
        if (index < 0 || index >= visible.size()) {
            hide();
            return;
        }
        accept(visible.get(index));
    }

    private void accept(String word) {
        if (word == null || word.isEmpty()) {
            hide();
            return;
        }

        int caret = area.getCaretPosition();
        String text = area.getText();
        int start = wordStart(text, caret);

        suppress = true;
        try {
            area.replaceText(start, caret, word);
            area.moveTo(start + word.length());
        } finally {
            suppress = false;
        }
        hide();
        area.requestFocus();
    }

    void hide() {
        if (popup.isShowing()) popup.hide();
        visible.clear();
        list.getItems().clear();
    }

    /** Для визуальных проверок. */
    boolean isShowingForTest() {
        return popup.isShowing();
    }

    /** Для визуальных проверок. */
    String selectedForTest() {
        return list.getSelectionModel().getSelectedItem();
    }

    // ===================== ЛОГИКА ПОДСКАЗОК =====================

    private static int wordStart(String text, int caret) {
        int position = Math.max(0, Math.min(caret, text.length()));
        while (position > 0 && isWordPart(text.charAt(position - 1))) position--;
        return position;
    }

    private static boolean isWordPart(char ch) {
        return Character.isLetterOrDigit(ch) || ch == '_' || ch == '$' || ch == '@';
    }

    static List<String> suggestions(Language language, String text, String prefix, int limit) {
        String query = prefix == null ? "" : prefix;
        List<Candidate> candidates = new ArrayList<>();
        Set<String> seen = new LinkedHashSet<>();

        if (language != null) {
            for (String word : language.completionWords()) {
                if (matchesPrefix(word, query) && seen.add(word)) {
                    candidates.add(new Candidate(word, 0, 0));
                }
            }
        }

        if (!query.isEmpty()) {
            Map<String, Integer> documentWords = new HashMap<>();
            collectDocumentWords(text == null ? "" : text, query, documentWords);
            for (Map.Entry<String, Integer> entry : documentWords.entrySet()) {
                String word = entry.getKey();
                if (seen.add(word)) {
                    candidates.add(new Candidate(word, 1, entry.getValue()));
                }
            }
        }

        candidates.sort(Comparator
                .comparingInt((Candidate c) -> c.source)
                .thenComparing((Candidate a, Candidate b) -> {
                    if (a.source == 1) {
                        int byCount = Integer.compare(b.count, a.count);
                        if (byCount != 0) return byCount;
                    }
                    int byLength = Integer.compare(a.word.length(), b.word.length());
                    if (byLength != 0) return byLength;
                    return String.CASE_INSENSITIVE_ORDER.compare(a.word, b.word);
                }));

        List<String> result = new ArrayList<>();
        int max = Math.max(1, limit);
        for (Candidate candidate : candidates) {
            if (result.size() >= max) break;
            result.add(candidate.word);
        }
        return result;
    }

    private static boolean matchesPrefix(String word, String prefix) {
        if (word == null || word.isEmpty()) return false;
        if (prefix.isEmpty()) return true;
        if (word.length() < prefix.length()) return false;
        return word.regionMatches(true, 0, prefix, 0, prefix.length());
    }

    private static void collectDocumentWords(String text, String prefix,
                                             Map<String, Integer> words) {
        // Ограничение защищает от подвисаний на очень больших файлах.
        int limit = Math.min(text.length(), 300_000);
        int position = 0;
        while (position < limit) {
            while (position < limit && !isWordPart(text.charAt(position))) position++;
            if (position >= limit) break;
            int start = position++;
            while (position < limit && isWordPart(text.charAt(position))) position++;
            String word = text.substring(start, position);
            if (word.length() < prefix.length()) continue;
            if (word.equalsIgnoreCase(prefix)) continue;
            if (!matchesPrefix(word, prefix)) continue;
            words.merge(word, 1, Integer::sum);
            if (words.size() >= 2000) break;
        }
    }

    private static final class Candidate {
        final String word;
        final int source;
        final int count;

        Candidate(String word, int source, int count) {
            this.word = word;
            this.source = source;
            this.count = count;
        }
    }
}
