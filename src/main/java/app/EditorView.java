package app;

import java.util.function.IntFunction;
import java.util.function.Supplier;
import javafx.scene.Node;
import javafx.scene.layout.BorderPane;
import javafx.scene.layout.StackPane;
import org.fxmisc.flowless.VirtualizedScrollPane;
import org.fxmisc.richtext.InlineCssTextArea;
import org.fxmisc.richtext.LineNumberFactory;
import org.fxmisc.richtext.util.UndoUtils;

/**
 * Область редактирования кода: само поле, его оформление, номера строк,
 * подсветка, скобки, полоса прокрутки и мини-карта в стиле VS Code.
 */
final class EditorView {
    final InlineCssTextArea area;
    final VirtualizedScrollPane<InlineCssTextArea> scroll;
    final Minimap minimap;
    private final BlockOverlay blockOverlay;
    private final IntFunction<Node> lineNumberFactory;
    private final CompletionPopup completion;
    private Language language = Language.PLAIN;
    /** Дополнительные курсоры (Alt+Click, Ctrl+Alt+Up/Down). */
    final MultiCursor multiCursor;
    /** Всё вместе: редактор + мини-карта справа. */
    final BorderPane view;

    private EditorView(InlineCssTextArea area, VirtualizedScrollPane<InlineCssTextArea> scroll,
                       Minimap minimap, MultiCursor multiCursor, BorderPane view,
                       BlockOverlay blockOverlay, IntFunction<Node> lineNumberFactory,
                       CompletionPopup completion) {
        this.area = area;
        this.scroll = scroll;
        this.minimap = minimap;
        this.multiCursor = multiCursor;
        this.view = view;
        this.blockOverlay = blockOverlay;
        this.lineNumberFactory = lineNumberFactory;
        this.completion = completion;
    }

    /** Показывает или скрывает колонку с номерами строк. */
    void setShowLineNumbers(boolean show) {
        area.setParagraphGraphicFactory(show ? lineNumberFactory : null);
        area.requestLayout();
    }

    /** Пересчитывает рамки блоков и мини-карту после изменения оформления. */
    void refreshDecorations() {
        blockOverlay.refresh();
        minimap.refresh();
    }

    /** Меняет цвета сплошной и пунктирной рамок блоков. */
    void setFrameColors(String solidColor, String dashedColor) {
        blockOverlay.setFrameColors(solidColor, dashedColor);
    }

    /** Текущий язык открытого файла. */
    Language language() {
        return language;
    }

    /** Смена языка: обновляет рамки блоков, мини-карту и подсказки. */
    void setLanguage(Language language) {
        Language next = language == null ? Language.PLAIN : language;
        this.language = next;
        if (completion != null) completion.hide();
        blockOverlay.setLanguage(next);
        minimap.setLanguage(next);
    }

    /** Скрывает всплывающий список автодополнения. */
    void hideCompletion() {
        if (completion != null) completion.hide();
    }

    /**
     * Создаёт редактор.
     *
     * @param onTextChanged вызывается после любого изменения текста
     * @param languageSupplier возвращает язык активной вкладки для подсказок
     */
    static EditorView create(Runnable onTextChanged, Supplier<Language> languageSupplier) {
        InlineCssTextArea codeField = new InlineCssTextArea();
        codeField.setStyle(
                "-fx-background-color: " + Styles.BACKGROUND + ";" +
                "-fx-font-size: 18px;"
        );

        String caretCss = ".styled-text-area .caret { -fx-stroke: #ffffff; }";
        codeField.getStylesheets().add(Styles.cssUrl(caretCss));

        codeField.setWrapText(false);

        // История Undo/Redo — только по тексту.
        // У InlineCssTextArea preserveStyle = true, из-за чего в историю попадают
        // и стильовые изменения: подсветка синтаксиса засоряла историю
        // и сбрасывала Redo сразу после Undo.
        codeField.setUndoManager(UndoUtils.plainTextUndoManager(codeField));

        codeField.textProperty().addListener((obs, oldText, newText) -> onTextChanged.run());

        // Мультикурсор ставим ДО обработки скобок: его фильтр должен первым
        // увидеть ввод, когда активны дополнительные курсоры.
        MultiCursor multiCursor = MultiCursor.install(codeField);
        BracketEditing.install(codeField);
        CompletionPopup completion = CompletionPopup.install(
                codeField, languageSupplier, () -> multiCursor.extraCaretCount() == 0);

        IntFunction<Node> numberFactory = LineNumberFactory.get(codeField);
        IntFunction<Node> styledNumberFactory = line -> {
            Node node = numberFactory.apply(line);
            node.setStyle(
                    "-fx-background-color: " + Styles.PANEL + ";" +
                    "-fx-text-fill: #888888;" +
                    "-fx-padding: 0 10 0 10;"
            );
            return node;
        };
        codeField.setParagraphGraphicFactory(styledNumberFactory);

        // Оболочка со скроллбарами: ползунок справа показывает,
        // в каком месте документа находится видимая область (как в VS Code).
        // Оформление полосы прокрутки задаётся в Styles.MENU_CSS.
        VirtualizedScrollPane<InlineCssTextArea> scroll = new VirtualizedScrollPane<>(codeField);

        // Рамки блоков рисуются на прозрачном слое поверх текста.
        // Слой не влияет на разметку и не перехватывает мышь.
        BlockOverlay blockOverlay = new BlockOverlay(codeField, scroll);
        // Canvas имеет min/pref размеры, равные своим текущим размерам.
        // Если оставить его управляемым, он «замораживает» высоту StackPane
        // на старом значении, и при появлении панели вкладок редактор
        // сдвигается вверх, пряча первую строку под вкладками.
        blockOverlay.setManaged(false);
        StackPane editorStack = new StackPane(scroll, blockOverlay);
        blockOverlay.widthProperty().bind(editorStack.widthProperty());
        blockOverlay.heightProperty().bind(editorStack.heightProperty());
        editorStack.setMinSize(0, 0);
        scroll.setMinSize(0, 0);

        Minimap minimap = new Minimap(codeField);
        BorderPane view = new BorderPane(editorStack);
        view.setMinSize(0, 0);
        view.setRight(minimap);

        return new EditorView(codeField, scroll, minimap, multiCursor, view, blockOverlay,
                styledNumberFactory, completion);
    }
}
