package app;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import java.util.Properties;
import javafx.scene.paint.Color;

/**
 * Пользовательские настройки редактора с сохранением в файл
 * {@code ~/.config/iron/settings.properties}.
 */
final class Settings {
    static final int MIN_FONT_SIZE = 10;
    static final int MAX_FONT_SIZE = 48;
    static final int MIN_TAB_SIZE = 1;
    static final int MAX_TAB_SIZE = 12;
    static final String DEFAULT_SOLID_FRAME_COLOR = "#8a8a8a";
    static final String DEFAULT_DASHED_FRAME_COLOR = "#8a8a8a";

    int fontSize = 18;
    int tabSize = 4;
    boolean wordWrap = false;
    boolean showMinimap = true;
    boolean showLineNumbers = true;
    /** Цвет сплошной рамки вокруг функций и процедурных блоков. */
    String solidFrameColor = DEFAULT_SOLID_FRAME_COLOR;
    /** Цвет пунктирной рамки вокруг классов и других ООП-блоков. */
    String dashedFrameColor = DEFAULT_DASHED_FRAME_COLOR;
    /** Путь к выбранному пользователем файлу шрифта; пусто — системный. */
    String fontPath = "";
    /** Название семейства, полученное при загрузке файла шрифта. */
    String fontFamily = "";

    private static Settings instance;

    /** Единственный экземпляр настроек (загружается с диска один раз). */
    static synchronized Settings get() {
        if (instance == null) instance = load();
        return instance;
    }

    /** Путь к файлу настроек (учитывает XDG_CONFIG_HOME). */
    static Path configPath() {
        String xdg = System.getenv("XDG_CONFIG_HOME");
        Path base;
        if (xdg != null && !xdg.isBlank()) {
            base = Paths.get(xdg);
        } else {
            base = Paths.get(System.getProperty("user.home", "."), ".config");
        }
        return base.resolve("iron").resolve("settings.properties");
    }

    /** Копирует значения из других настроек. */
    void copyFrom(Settings other) {
        if (other == null) return;
        fontSize = clamp(other.fontSize, MIN_FONT_SIZE, MAX_FONT_SIZE);
        tabSize = clamp(other.tabSize, MIN_TAB_SIZE, MAX_TAB_SIZE);
        wordWrap = other.wordWrap;
        showMinimap = other.showMinimap;
        showLineNumbers = other.showLineNumbers;
        solidFrameColor = normalizeColor(
                other.solidFrameColor, DEFAULT_SOLID_FRAME_COLOR);
        dashedFrameColor = normalizeColor(
                other.dashedFrameColor, DEFAULT_DASHED_FRAME_COLOR);
        fontPath = other.fontPath == null ? "" : other.fontPath;
        fontFamily = other.fontFamily == null ? "" : other.fontFamily;
    }

    /** Создаёт независимую копию (для диалога настроек). */
    Settings copy() {
        Settings copy = new Settings();
        copy.copyFrom(this);
        return copy;
    }

    /** Сохраняет настройки; ошибки записи не должны ломать приложение. */
    void save() {
        Properties properties = new Properties();
        properties.setProperty("fontSize", Integer.toString(fontSize));
        properties.setProperty("tabSize", Integer.toString(tabSize));
        properties.setProperty("wordWrap", Boolean.toString(wordWrap));
        properties.setProperty("showMinimap", Boolean.toString(showMinimap));
        properties.setProperty("showLineNumbers", Boolean.toString(showLineNumbers));
        properties.setProperty("solidFrameColor", solidFrameColor);
        properties.setProperty("dashedFrameColor", dashedFrameColor);
        properties.setProperty("fontPath", fontPath);
        properties.setProperty("fontFamily", fontFamily);

        Path path = configPath();
        try {
            Files.createDirectories(path.getParent());
            try (OutputStream out = Files.newOutputStream(path)) {
                properties.store(out, "Iron IDE settings");
            }
        } catch (IOException exception) {
            System.err.println("Не удалось сохранить настройки: " + exception.getMessage());
        }
    }

    private static Settings load() {
        Settings settings = new Settings();
        Path path = configPath();
        if (!Files.isRegularFile(path)) return settings;

        Properties properties = new Properties();
        try (InputStream in = Files.newInputStream(path)) {
            properties.load(in);
        } catch (IOException exception) {
            System.err.println("Не удалось прочитать настройки: " + exception.getMessage());
            return settings;
        }

        settings.fontSize = parseInt(properties.getProperty("fontSize"), settings.fontSize,
                MIN_FONT_SIZE, MAX_FONT_SIZE);
        settings.tabSize = parseInt(properties.getProperty("tabSize"), settings.tabSize,
                MIN_TAB_SIZE, MAX_TAB_SIZE);
        settings.wordWrap = parseBoolean(properties.getProperty("wordWrap"), settings.wordWrap);
        settings.showMinimap = parseBoolean(properties.getProperty("showMinimap"), settings.showMinimap);
        settings.showLineNumbers = parseBoolean(
                properties.getProperty("showLineNumbers"), settings.showLineNumbers);
        settings.solidFrameColor = normalizeColor(
                properties.getProperty("solidFrameColor"), DEFAULT_SOLID_FRAME_COLOR);
        settings.dashedFrameColor = normalizeColor(
                properties.getProperty("dashedFrameColor"), DEFAULT_DASHED_FRAME_COLOR);
        settings.fontPath = properties.getProperty("fontPath", "").trim();
        settings.fontFamily = properties.getProperty("fontFamily", "").trim();
        return settings;
    }

    /** Проверяет и нормализует цвет JavaFX в формат {@code #RRGGBB[AA]}. */
    static String normalizeColor(String value, String fallback) {
        if (value == null || value.isBlank()) return fallback;
        try {
            return colorToHex(Color.web(value.trim()));
        } catch (RuntimeException invalidColor) {
            return fallback;
        }
    }

    /** Преобразует цвет в стабильный hex-формат для settings.properties. */
    static String colorToHex(Color color) {
        if (color == null) return DEFAULT_SOLID_FRAME_COLOR;
        int red = (int) Math.round(color.getRed() * 255);
        int green = (int) Math.round(color.getGreen() * 255);
        int blue = (int) Math.round(color.getBlue() * 255);
        int alpha = (int) Math.round(color.getOpacity() * 255);
        String rgb = String.format(Locale.ROOT, "#%02x%02x%02x", red, green, blue);
        return alpha >= 255 ? rgb : rgb + String.format(Locale.ROOT, "%02x", alpha);
    }

    private static int parseInt(String value, int fallback, int min, int max) {
        if (value == null) return fallback;
        try {
            return clamp(Integer.parseInt(value.trim()), min, max);
        } catch (NumberFormatException exception) {
            return fallback;
        }
    }

    private static boolean parseBoolean(String value, boolean fallback) {
        if (value == null) return fallback;
        String normalized = value.trim();
        if (normalized.equalsIgnoreCase("true")) return true;
        if (normalized.equalsIgnoreCase("false")) return false;
        return fallback;
    }

    private static int clamp(int value, int min, int max) {
        return Math.max(min, Math.min(max, value));
    }
}
