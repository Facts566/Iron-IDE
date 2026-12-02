package app;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.IdentityHashMap;
import java.util.Map;

/**
 * JNI-мост к нативному сканеру Iron (Zig).
 *
 * <p>Если библиотека недоступна, методы возвращают {@code null}, и вызывающий
 * код автоматически использует Java-реализацию. Это сохраняет приложение
 * работоспособным при сборке без Zig и на неподдерживаемых платформах.</p>
 */
final class NativeScanner {
    private static final boolean LOADED;
    private static volatile boolean disabled;
    private static final Map<Language, byte[]> CONFIGS = new IdentityHashMap<>();

    static {
        boolean loaded = false;
        try {
            String override = System.getProperty("iron.native.library");
            if (override != null && !override.isBlank()) {
                System.load(Path.of(override).toAbsolutePath().toString());
                loaded = true;
            } else if (loadBundled()) {
                loaded = true;
            }
        } catch (Throwable failure) {
            System.err.println("Iron: native scanner disabled, using Java fallback: "
                    + failure.getMessage());
        }
        LOADED = loaded;
    }

    private NativeScanner() {
    }

    static boolean available() {
        return LOADED && !disabled;
    }

    /** Диапазоны строк/комментариев: [start, end, type, ...]. */
    static int[] findLiterals(String text, Language language) {
        if (!available() || text == null) return null;
        try {
            return findLiterals0(text, config(language));
        } catch (UnsatisfiedLinkError | RuntimeException failure) {
            disable(failure);
            return null;
        }
    }

    /** Блоки: [startParagraph, endParagraph, oop, ...]. */
    static int[] detectBlocks(String text, Language language) {
        if (!available() || text == null) return null;
        try {
            return detectBlocks0(text, config(language));
        } catch (UnsatisfiedLinkError | RuntimeException failure) {
            disable(failure);
            return null;
        }
    }

    private static void disable(Throwable failure) {
        disabled = true;
        System.err.println("Iron: native scanner failed at runtime, using Java fallback: "
                + failure.getMessage());
    }

    private static boolean loadBundled() {
        // jlink-образ может содержать библиотеку рядом с lib/modules.
        Path imageLibrary = Path.of(System.getProperty("java.home"), "lib",
                "libiron_native.so");
        if (Files.isRegularFile(imageLibrary)) {
            System.load(imageLibrary.toAbsolutePath().toString());
            return true;
        }

        // Обычная сборка: библиотека лежит в ресурсах рядом с классом.
        try (InputStream stream = NativeScanner.class.getResourceAsStream("libiron_native.so")) {
            if (stream == null) return false;

            Path temporary = Files.createTempFile("iron-native-", ".so");
            try {
                Files.copy(stream, temporary, StandardCopyOption.REPLACE_EXISTING);
                temporary.toFile().deleteOnExit();
                System.load(temporary.toAbsolutePath().toString());
                return true;
            } catch (Throwable failure) {
                Files.deleteIfExists(temporary);
                throw failure;
            }
        } catch (IOException failure) {
            throw new RuntimeException(failure);
        }
    }

    private static byte[] config(Language language) {
        if (language == null) language = Language.PLAIN;
        synchronized (CONFIGS) {
            byte[] cached = CONFIGS.get(language);
            if (cached != null) return cached;

            byte[] built = buildConfig(language);
            CONFIGS.put(language, built);
            return built;
        }
    }

    private static byte[] buildConfig(Language language) {
        int flags = 0;
        if (language.remComments) flags |= 1 << 0;
        if (language.tripleQuotes) flags |= 1 << 1;
        if (language.verbatimAtStrings) flags |= 1 << 2;
        if (language.rawRStrings) flags |= 1 << 3;
        if (language.cppRawStrings) flags |= 1 << 4;
        if (language.luaLongStrings) flags |= 1 << 5;
        if (language.doubleQuoteStrings) flags |= 1 << 6;
        if (language.singleQuoteStrings) flags |= 1 << 7;
        if (language.backtickStrings) flags |= 1 << 8;
        if (language.backslashEscape) flags |= 1 << 9;
        if (language.doubledQuoteEscape) flags |= 1 << 10;
        if (language.rustLifetimes) flags |= 1 << 11;
        if (language.zigMultilineStrings) flags |= 1 << 12;
        if (language.nestedBlockComments) flags |= 1 << 13;

        try {
            ByteArrayOutputStream bytes = new ByteArrayOutputStream(128);
            DataOutputStream out = new DataOutputStream(bytes);
            out.writeInt(flags);

            out.writeShort(language.blockComments.length);
            for (String[] pair : language.blockComments) {
                writeToken(out, pair[0]);
                writeToken(out, pair[1]);
            }

            out.writeShort(language.lineComments.length);
            for (String token : language.lineComments) {
                writeToken(out, token);
            }

            out.flush();
            return bytes.toByteArray();
        } catch (IOException impossible) {
            throw new IllegalStateException(impossible);
        }
    }

    private static void writeToken(DataOutputStream out, String token) throws IOException {
        byte[] bytes = token.getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 0xFFFF) {
            throw new IllegalArgumentException("comment token is too long");
        }
        out.writeShort(bytes.length);
        out.write(bytes);
    }

    private static native int[] findLiterals0(String text, byte[] config);

    private static native int[] detectBlocks0(String text, byte[] config);
}
