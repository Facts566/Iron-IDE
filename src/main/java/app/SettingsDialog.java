package app;

import java.io.File;
import java.nio.file.Path;
import java.util.Optional;
import javafx.geometry.Insets;
import javafx.scene.control.Button;
import javafx.scene.control.ButtonBar.ButtonData;
import javafx.scene.control.ButtonType;
import javafx.scene.control.CheckBox;
import javafx.scene.control.ColorPicker;
import javafx.scene.control.Dialog;
import javafx.scene.control.Label;
import javafx.scene.control.Spinner;
import javafx.scene.control.TextField;
import javafx.scene.layout.GridPane;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.paint.Color;
import javafx.stage.FileChooser;
import javafx.stage.Window;

/**
 * Диалог настроек редактора. Возвращает новую копию настроек,
 * которую главное окно применяет и сохраняет.
 */
final class SettingsDialog {
    private SettingsDialog() {
    }

    static Optional<Settings> show(Window owner, Settings current) {
        Settings draft = current.copy();

        Dialog<ButtonType> dialog = new Dialog<>();
        dialog.setTitle("Настройки");
        if (owner != null) dialog.initOwner(owner);

        ButtonType saveButton = new ButtonType("Сохранить", ButtonData.OK_DONE);
        ButtonType cancelButton = new ButtonType("Отмена", ButtonData.CANCEL_CLOSE);
        dialog.getDialogPane().getButtonTypes().addAll(saveButton, cancelButton);

        Spinner<Integer> fontSize = new Spinner<>(
                Settings.MIN_FONT_SIZE, Settings.MAX_FONT_SIZE, draft.fontSize);
        fontSize.setEditable(true);
        fontSize.setPrefWidth(90);
        fontSize.setTooltip(Styles.tooltip("Размер шрифта редактора в пикселях"));

        Spinner<Integer> tabSize = new Spinner<>(
                Settings.MIN_TAB_SIZE, Settings.MAX_TAB_SIZE, draft.tabSize);
        tabSize.setEditable(true);
        tabSize.setPrefWidth(90);
        tabSize.setTooltip(Styles.tooltip("Сколько пробелов вставляет клавиша Tab"));

        CheckBox wordWrap = new CheckBox("Переносить длинные строки");
        wordWrap.setSelected(draft.wordWrap);
        wordWrap.setTooltip(Styles.tooltip("Переносить строки по ширине окна вместо прокрутки"));

        CheckBox showMinimap = new CheckBox("Показывать мини-карту");
        showMinimap.setSelected(draft.showMinimap);
        showMinimap.setTooltip(Styles.tooltip("Уменьшенная карта файла справа от редактора"));

        CheckBox showLineNumbers = new CheckBox("Показывать номера строк");
        showLineNumbers.setSelected(draft.showLineNumbers);
        showLineNumbers.setTooltip(Styles.tooltip("Колонка с номерами строк слева"));

        TextField fontField = new TextField(fontLabel(draft));
        fontField.setEditable(false);
        fontField.setPrefWidth(230);
        fontField.setTooltip(Styles.tooltip("Текущий шрифт редактора"));
        Button chooseFont = new Button("Выбрать…");
        chooseFont.setTooltip(Styles.tooltip("Загрузить шрифт из файла .ttf, .otf, .ttc или .otc"));
        Button resetFont = new Button("Сбросить");
        resetFont.setTooltip(Styles.tooltip("Вернуть системный шрифт по умолчанию"));
        HBox fontRow = new HBox(6, fontField, chooseFont, resetFont);
        HBox.setHgrow(fontField, Priority.ALWAYS);

        ColorPicker solidColor = new ColorPicker(colorOf(
                draft.solidFrameColor, Settings.DEFAULT_SOLID_FRAME_COLOR));
        solidColor.setPrefWidth(150);
        solidColor.setTooltip(Styles.tooltip(
                "Сплошная рамка: функции, методы и процедурные блоки"));

        ColorPicker dashedColor = new ColorPicker(colorOf(
                draft.dashedFrameColor, Settings.DEFAULT_DASHED_FRAME_COLOR));
        dashedColor.setPrefWidth(150);
        dashedColor.setTooltip(Styles.tooltip(
                "Пунктирная рамка: классы, структуры, enum и другие ООП-блоки"));

        chooseFont.setOnAction(event -> {
            FileChooser chooser = new FileChooser();
            chooser.setTitle("Выбрать шрифт редактора");
            if (draft.fontPath != null && !draft.fontPath.isBlank()) {
                try {
                    Path currentFont = Path.of(draft.fontPath);
                    if (currentFont.getParent() != null
                            && currentFont.getParent().toFile().isDirectory()) {
                        chooser.setInitialDirectory(currentFont.getParent().toFile());
                    }
                } catch (RuntimeException ignored) {
                    // Некорректный старый путь — откроем файловый диалог по умолчанию.
                }
            }
            chooser.getExtensionFilters().add(new FileChooser.ExtensionFilter(
                    "Шрифты", "*.ttf", "*.otf", "*.ttc", "*.otc"));
            chooser.getExtensionFilters().add(
                    new FileChooser.ExtensionFilter("Все файлы", "*.*"));

            File selected = chooser.showOpenDialog(owner);
            if (selected == null) return;

            String family = AppFonts.familyOf(selected.toPath());
            if (family.isBlank()) {
                Dialogs.showError(owner, "Не удалось загрузить шрифт",
                        "Файл не является шрифтом или повреждён:\n" + selected.getAbsolutePath());
                return;
            }
            draft.fontPath = selected.getAbsolutePath();
            draft.fontFamily = family;
            fontField.setText(family);
        });

        resetFont.setOnAction(event -> {
            draft.fontPath = "";
            draft.fontFamily = "";
            fontField.setText("По умолчанию");
        });

        GridPane grid = new GridPane();
        grid.setHgap(14);
        grid.setVgap(12);
        grid.setPadding(new Insets(18, 20, 6, 20));

        int row = 0;
        grid.add(new Label("Шрифт редактора"), 0, row);
        grid.add(fontRow, 1, row++);
        grid.add(new Label("Размер шрифта"), 0, row);
        grid.add(fontSize, 1, row++);
        grid.add(new Label("Ширина отступа (пробелов)"), 0, row);
        grid.add(tabSize, 1, row++);
        grid.add(new Label("Цвет сплошной линии"), 0, row);
        grid.add(solidColor, 1, row++);
        grid.add(new Label("Цвет пунктирной линии"), 0, row);
        grid.add(dashedColor, 1, row++);
        grid.add(wordWrap, 0, row++, 2, 1);
        grid.add(showMinimap, 0, row++, 2, 1);
        grid.add(showLineNumbers, 0, row++, 2, 1);

        Label hint = new Label("Настройки сохраняются в " + Settings.configPath());
        hint.getStyleClass().add("settings-hint");
        grid.add(hint, 0, row, 2, 1);

        dialog.getDialogPane().setContent(grid);
        dialog.getDialogPane().setPrefWidth(560);
        dialog.setOnShowing(event -> Dialogs.styleDialog(dialog.getDialogPane()));

        Optional<ButtonType> result = dialog.showAndWait();
        if (result.isEmpty() || result.get() != saveButton) return Optional.empty();

        Settings updated = new Settings();
        updated.copyFrom(draft);
        updated.fontSize = readSpinner(fontSize, Settings.MIN_FONT_SIZE, Settings.MAX_FONT_SIZE);
        updated.tabSize = readSpinner(tabSize, Settings.MIN_TAB_SIZE, Settings.MAX_TAB_SIZE);
        updated.wordWrap = wordWrap.isSelected();
        updated.showMinimap = showMinimap.isSelected();
        updated.showLineNumbers = showLineNumbers.isSelected();
        updated.solidFrameColor = Settings.colorToHex(solidColor.getValue());
        updated.dashedFrameColor = Settings.colorToHex(dashedColor.getValue());
        return Optional.of(updated);
    }

    private static Color colorOf(String value, String fallback) {
        return Color.web(Settings.normalizeColor(value, fallback));
    }

    private static String fontLabel(Settings settings) {
        if (settings.fontFamily != null && !settings.fontFamily.isBlank()) {
            return settings.fontFamily;
        }
        return "По умолчанию";
    }

    /** Учитывает текст, введённый в поле прямым набором (без Enter). */
    private static int readSpinner(Spinner<Integer> spinner, int min, int max) {
        try {
            int value = Integer.parseInt(spinner.getEditor().getText().trim());
            return Math.max(min, Math.min(max, value));
        } catch (NumberFormatException exception) {
            Integer value = spinner.getValue();
            return value == null ? min : value;
        }
    }
}
