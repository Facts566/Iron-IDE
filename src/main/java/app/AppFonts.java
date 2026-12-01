package app;

import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import javafx.scene.text.Font;

/**
 * Загрузка пользовательского шрифта из файла (.ttf/.otf/.ttc).
 *
 * <p>JavaFX регистрирует загруженный шрифт в своей внутренней таблице.
 * Здесь дополнительно кэшируется название семейства, чтобы не читать файл
 * при каждом изменении текста или применении настроек.</p>
 */
final class AppFonts {
    private static String cachedPath = "";
    private static long cachedModified = -1;
    private static String cachedFamily = "";
    private static Font cachedFont;

    private AppFonts() {
    }

    /** Название семейства для файла шрифта или пустая строка, если файл не шрифт. */
    static String familyOf(Path path) {
        if (path == null || !Files.isRegularFile(path)) return "";
        try (InputStream in = Files.newInputStream(path)) {
            Font font = Font.loadFont(in, 14);
            if (font == null) return "";
            cachedFont = font;
            cachedPath = path.toAbsolutePath().toString();
            try {
                cachedModified = Files.getLastModifiedTime(path).toMillis();
            } catch (Exception ignored) {
                cachedModified = -1;
            }
            cachedFamily = font.getFamily();
            return cachedFamily;
        } catch (Exception exception) {
            return "";
        }
    }

    /** Загружает шрифт из настроек; при ошибке возвращает пустую строку. */
    static String resolve(String fontPath, String fallbackFamily) {
        if (fontPath == null || fontPath.isBlank()) return "";
        Path path;
        try {
            path = Path.of(fontPath);
        } catch (RuntimeException invalidPath) {
            return "";
        }
        if (!Files.isRegularFile(path)) return "";

        try {
            long modified = Files.getLastModifiedTime(path).toMillis();
            String absolute = path.toAbsolutePath().toString();
            if (absolute.equals(cachedPath) && modified == cachedModified
                    && !cachedFamily.isBlank()) {
                return cachedFamily;
            }
            String loaded = familyOf(path);
            if (!loaded.isBlank()) return loaded;
        } catch (Exception ignored) {
            // Ниже — запасной вариант по сохранённому имени семейства.
        }

        // Если файл временно недоступен, но семейство уже установлено в системе,
        // JavaFX всё равно сможет его найти по имени.
        if (fallbackFamily != null && !fallbackFamily.isBlank()) {
            try {
                Font font = Font.font(fallbackFamily, 14);
                if (font != null && fallbackFamily.equalsIgnoreCase(font.getFamily())) {
                    return font.getFamily();
                }
            } catch (RuntimeException ignored) {
                // Оставляем системный шрифт по умолчанию.
            }
        }
        return "";
    }

    /** Безопасное CSS-свойство семейства шрифта. */
    static String cssFamily(String family) {
        if (family == null || family.isBlank()) return "";
        String escaped = family.replace("\\", "\\\\").replace("\"", "\\\"");
        return "-fx-font-family: \"" + escaped + "\";";
    }

    /** Не даёт сборщику мусора выгрузить загруженный шрифт. */
    static Font loadedFont() {
        return cachedFont;
    }
}
