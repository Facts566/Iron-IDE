package app;

import java.util.Optional;
import javafx.geometry.Insets;
import javafx.scene.control.ButtonBar.ButtonData;
import javafx.scene.control.ButtonType;
import javafx.scene.control.CheckBox;
import javafx.scene.control.Dialog;
import javafx.scene.control.Label;
import javafx.scene.control.Spinner;
import javafx.scene.layout.GridPane;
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

        Spinner<Integer> tabSize = new Spinner<>(
                Settings.MIN_TAB_SIZE, Settings.MAX_TAB_SIZE, draft.tabSize);
        tabSize.setEditable(true);
        tabSize.setPrefWidth(90);

        CheckBox wordWrap = new CheckBox("Переносить длинные строки");
        wordWrap.setSelected(draft.wordWrap);

        CheckBox showMinimap = new CheckBox("Показывать мини-карту");
        showMinimap.setSelected(draft.showMinimap);

        CheckBox showLineNumbers = new CheckBox("Показывать номера строк");
        showLineNumbers.setSelected(draft.showLineNumbers);

        GridPane grid = new GridPane();
        grid.setHgap(14);
        grid.setVgap(12);
        grid.setPadding(new Insets(18, 20, 6, 20));

        int row = 0;
        grid.add(new Label("Размер шрифта"), 0, row);
        grid.add(fontSize, 1, row++);
        grid.add(new Label("Ширина отступа (пробелов)"), 0, row);
        grid.add(tabSize, 1, row++);
        grid.add(wordWrap, 0, row++, 2, 1);
        grid.add(showMinimap, 0, row++, 2, 1);
        grid.add(showLineNumbers, 0, row++, 2, 1);

        Label hint = new Label("Настройки сохраняются в " + Settings.configPath());
        hint.getStyleClass().add("settings-hint");
        grid.add(hint, 0, row, 2, 1);

        dialog.getDialogPane().setContent(grid);
        dialog.getDialogPane().setPrefWidth(420);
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
        return Optional.of(updated);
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
