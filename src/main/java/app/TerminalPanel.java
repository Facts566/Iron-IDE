package app;

import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Supplier;
import javafx.application.Platform;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;
import javafx.scene.input.KeyCode;
import javafx.scene.input.KeyEvent;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.Region;
import javafx.scene.layout.VBox;

/**
 * Встроенный терминал: выполняет команды оболочки в рабочей папке проекта
 * и показывает их вывод. Поддерживает {@code cd}, {@code clear}, историю
 * команд по стрелкам и принудительную остановку процесса.
 */
final class TerminalPanel extends VBox {
    private static final int MAX_OUTPUT = 400_000;

    private final Supplier<Path> defaultDirectory;
    private final Runnable onClose;

    private final TextArea output = new TextArea();
    private final TextField input = new TextField();
    private final Label prompt = new Label("$");
    private final Label title = new Label("TERMINAL");
    private final List<String> history = new ArrayList<>();

    private Path cwd;
    private Process runningProcess;
    private int historyIndex;
    private boolean announced;

    TerminalPanel(Supplier<Path> defaultDirectory, Runnable onClose) {
        this.defaultDirectory = defaultDirectory;
        this.onClose = onClose;

        getStyleClass().add("terminal-panel");
        setPrefHeight(230);
        setMinHeight(110);
        setMaxHeight(420);

        Label titleLabel = title;
        titleLabel.getStyleClass().add("terminal-title");
        titleLabel.setTooltip(Styles.tooltip("Встроенный терминал"));

        Button clearButton = toolButton("Очистить", "Очистить вывод терминала", this::clear);
        Button stopButton = toolButton("Стоп", "Остановить запущенный процесс", this::stopProcess);
        Button closeButton = toolButton("×", "Скрыть терминал", onClose);
        closeButton.getStyleClass().add("terminal-close");

        Region spacer = new Region();
        HBox.setHgrow(spacer, Priority.ALWAYS);

        HBox header = new HBox(8, titleLabel, spacer, clearButton, stopButton, closeButton);
        header.getStyleClass().add("terminal-header");
        header.setAlignment(Pos.CENTER_LEFT);

        output.setEditable(false);
        output.setWrapText(false);
        output.getStyleClass().add("terminal-output");
        output.setFocusTraversable(false);
        VBox.setVgrow(output, Priority.ALWAYS);

        prompt.getStyleClass().add("terminal-prompt");
        prompt.setMinWidth(Region.USE_PREF_SIZE);

        input.getStyleClass().add("terminal-input");
        input.setPromptText("Введите команду и нажмите Enter");
        input.setOnKeyPressed(this::onInputKey);
        HBox.setHgrow(input, Priority.ALWAYS);

        HBox inputRow = new HBox(8, prompt, input);
        inputRow.getStyleClass().add("terminal-input-row");
        inputRow.setAlignment(Pos.CENTER_LEFT);

        getChildren().addAll(header, output, inputRow);
    }

    /** Показывает приветствие и переводит фокус в строку ввода. */
    void open() {
        if (!announced) {
            announced = true;
            append("Iron terminal\n");
            append("Рабочая папка: " + displayPath(currentDirectory()) + "\n");
            append("Введите help для подсказки.\n\n");
        }
        updatePrompt();
        Platform.runLater(input::requestFocus);
    }

    /** Задаёт рабочую папку (например, при открытии проекта). */
    void setWorkingDirectory(Path directory) {
        if (directory != null && Files.isDirectory(directory)) {
            cwd = directory;
            updatePrompt();
        }
    }

    private Button toolButton(String text, String hint, Runnable action) {
        Button button = new Button(text);
        button.getStyleClass().add("terminal-btn");
        button.setTooltip(Styles.tooltip(hint));
        button.setOnAction(event -> action.run());
        return button;
    }

    private void onInputKey(KeyEvent event) {
        if (event.getCode() == KeyCode.ENTER) {
            String command = input.getText();
            input.clear();
            if (!command.isBlank()) {
                if (history.isEmpty() || !history.get(history.size() - 1).equals(command)) {
                    history.add(command);
                }
                historyIndex = history.size();
            }
            execute(command);
            event.consume();
            return;
        }

        if (event.getCode() == KeyCode.UP) {
            if (!history.isEmpty() && historyIndex > 0) {
                historyIndex--;
                input.setText(history.get(historyIndex));
                input.positionCaret(input.getLength());
            }
            event.consume();
            return;
        }

        if (event.getCode() == KeyCode.DOWN) {
            if (historyIndex < history.size() - 1) {
                historyIndex++;
                input.setText(history.get(historyIndex));
            } else {
                historyIndex = history.size();
                input.clear();
            }
            input.positionCaret(input.getLength());
            event.consume();
        }
    }

    private void execute(String rawCommand) {
        String command = rawCommand == null ? "" : rawCommand.trim();
        if (command.isEmpty()) return;

        if (command.equalsIgnoreCase("clear") || command.equalsIgnoreCase("cls")) {
            clear();
            return;
        }
        if (command.equalsIgnoreCase("exit")) {
            onClose.run();
            return;
        }
        if (command.equalsIgnoreCase("help")) {
            append("Доступно: любые команды оболочки (/bin/sh -c), а также\n");
            append("  cd <папка>   сменить рабочую папку\n");
            append("  pwd          показать текущую папку\n");
            append("  clear        очистить вывод\n");
            append("  exit         закрыть терминал\n\n");
            return;
        }
        if (command.equalsIgnoreCase("pwd")) {
            append(displayPath(currentDirectory()) + "\n");
            return;
        }
        if (isCd(command)) {
            changeDirectory(command.substring(2).trim());
            return;
        }

        append(displayPath(currentDirectory()) + " $ " + command + "\n");
        runCommand(command);
    }

    private static boolean isCd(String command) {
        if (command.length() < 2 || !command.regionMatches(true, 0, "cd", 0, 2)) return false;
        return command.length() == 2 || Character.isWhitespace(command.charAt(2));
    }

    private void changeDirectory(String argument) {
        String value = unquote(argument);
        Path home = Paths.get(System.getProperty("user.home", "."));
        Path target;
        if (value.isEmpty() || value.equals("~")) {
            target = home;
        } else if (value.equals("..")) {
            target = currentDirectory().getParent();
        } else if (value.startsWith("~/")) {
            target = home.resolve(value.substring(2));
        } else {
            target = Paths.get(value);
            if (!target.isAbsolute()) target = currentDirectory().resolve(target);
        }

        if (target == null) {
            append("cd: некуда переходить\n");
            return;
        }
        target = target.normalize();
        if (!Files.isDirectory(target)) {
            append("cd: нет такой папки: " + unquote(argument) + "\n");
            return;
        }
        cwd = target;
        updatePrompt();
        append(displayPath(cwd) + "\n");
    }

    private static String unquote(String value) {
        if (value == null) return "";
        String trimmed = value.trim();
        if (trimmed.length() >= 2
                && ((trimmed.startsWith("\"") && trimmed.endsWith("\""))
                || (trimmed.startsWith("'") && trimmed.endsWith("'")))) {
            return trimmed.substring(1, trimmed.length() - 1);
        }
        return trimmed;
    }

    private void runCommand(String command) {
        Path directory = currentDirectory();
        ProcessBuilder builder;
        if (isWindows()) {
            builder = new ProcessBuilder("cmd.exe", "/c", command);
        } else {
            builder = new ProcessBuilder("/bin/sh", "-c", command);
        }
        builder.directory(directory.toFile());
        builder.redirectErrorStream(true);

        Process process;
        try {
            process = builder.start();
        } catch (IOException exception) {
            append("Не удалось запустить команду: " + exception.getMessage() + "\n");
            return;
        }

        runningProcess = process;
        Thread reader = new Thread(() -> readOutput(process), "iron-terminal-reader");
        reader.setDaemon(true);
        reader.start();
    }

    private void readOutput(Process process) {
        try (Reader in = new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8)) {
            char[] buffer = new char[2048];
            int read;
            while ((read = in.read(buffer)) != -1) {
                String chunk = new String(buffer, 0, read);
                Platform.runLater(() -> append(chunk));
            }
        } catch (IOException ignored) {
            // процесс завершён или остановлен
        }

        int exitCode;
        try {
            exitCode = process.waitFor();
        } catch (InterruptedException exception) {
            Thread.currentThread().interrupt();
            return;
        }
        Platform.runLater(() -> {
            if (runningProcess == process) runningProcess = null;
            if (exitCode != 0) {
                append("\n[код возврата " + exitCode + "]\n");
            } else {
                append("\n");
            }
        });
    }

    private void stopProcess() {
        Process process = runningProcess;
        if (process != null && process.isAlive()) {
            process.destroyForcibly();
            append("\n[процесс остановлен]\n");
        }
    }

    private Path currentDirectory() {
        if (cwd != null && Files.isDirectory(cwd)) return cwd;
        Path fallback = defaultDirectory == null ? null : defaultDirectory.get();
        if (fallback != null && Files.isDirectory(fallback)) {
            return fallback;
        }
        return Paths.get(System.getProperty("user.home", "."));
    }

    private void updatePrompt() {
        Path directory = currentDirectory();
        Path name = directory.getFileName();
        prompt.setText((name == null ? directory.toString() : name.toString()) + " $");
        prompt.setTooltip(Styles.tooltip(displayPath(directory)));
    }

    private String displayPath(Path path) {
        String home = System.getProperty("user.home", "");
        String value = path.toString();
        if (!home.isEmpty()) {
            if (value.equals(home)) return "~";
            if (value.startsWith(home + "/") || value.startsWith(home + "\\")) {
                return "~" + value.substring(home.length());
            }
        }
        return value;
    }

    private void append(String text) {
        if (text == null || text.isEmpty()) return;
        String current = output.getText();
        String next = current + text;
        if (next.length() > MAX_OUTPUT) {
            next = next.substring(next.length() - MAX_OUTPUT);
        }
        output.setText(next);
        output.positionCaret(output.getLength());
    }

    private void clear() {
        output.clear();
        input.requestFocus();
    }

    private static boolean isWindows() {
        return System.getProperty("os.name", "").toLowerCase().contains("win");
    }
}
