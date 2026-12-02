package app;

import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.fxmisc.richtext.InlineCssTextArea;

/**
 * Подсветка синтаксиса с поддержкой разных языков.
 *
 * <p>Правила комментариев, строк, ключевых слов, типов и чисел берутся из
 * {@link Language}, поэтому один и тот же редактор корректно подсвечивает
 * Python, Java, JavaScript, C#, Rust, Zig, D, C/C++, Go, Groovy, Scala,
 * Kotlin, Lua, Basic, VBS, GDScript, Assembler и Pascal.</p>
 */
final class SyntaxHighlighter {
    static final int LITERAL_STRING = 0;
    static final int LITERAL_COMMENT = 1;

    private static final String COLOR_KEYWORD = "#569cd6";
    private static final String COLOR_TYPE = "#4ec9b0";
    private static final String COLOR_NUMBER = "#b5cea8";
    private static final String COLOR_FUNCTION = "#ffd700";
    private static final String COLOR_COMMENT = "#6a9955";
    private static final String COLOR_STRING = "#ce9178";
    private static final String COLOR_PREPROCESSOR = "#c586c0";
    private static final String COLOR_ANNOTATION = "#dcdcaa";

    private static final Pattern CAPITALIZED_TYPE =
            Pattern.compile("\\b[A-Z][A-Za-z0-9_]*\\b");

    private SyntaxHighlighter() {
    }

    /** Подсветка для неизвестного языка (универсальные правила). */
    static void apply(InlineCssTextArea area) {
        apply(area, Language.PLAIN);
    }

    /** Подсветка текста по правилам указанного языка. */
    static void apply(InlineCssTextArea area, Language language) {
        if (language == null) language = Language.PLAIN;
        String text = area.getText();
        if (text.isEmpty()) return;

        area.setStyle(0, text.length(), "-fx-fill: #d4d4d4;");

        int[] literals = findLiterals(text, language);

        // Более поздняя подсветка перекрывает предыдущую.
        highlight(area, text, language.keywordsPattern(), COLOR_KEYWORD, "bold", literals);
        highlight(area, text, language.typesPattern(), COLOR_TYPE, "normal", literals);
        if (language.capitalizedTypes) {
            highlight(area, text, CAPITALIZED_TYPE, COLOR_TYPE, "normal", literals);
        }
        highlight(area, text, language.numbersPattern(), COLOR_NUMBER, "normal", literals);
        highlightFunctions(area, text, language, literals);

        if (language.labelPattern() != null) {
            highlight(area, text, language.labelPattern(), 1,
                    COLOR_FUNCTION, "bold", literals);
        }
        if (language.directivePattern() != null) {
            highlight(area, text, language.directivePattern(), 1,
                    COLOR_PREPROCESSOR, "bold", literals);
        }

        if (language.preprocessorRegex != null) {
            highlight(area, text, Pattern.compile(language.preprocessorRegex, Pattern.MULTILINE),
                    COLOR_PREPROCESSOR, "bold", literals);
        }
        if (language.annotationRegex != null) {
            highlight(area, text, Pattern.compile(language.annotationRegex),
                    COLOR_ANNOTATION, "normal", literals);
        }

        // Строки и комментарии — поверх всего остального.
        for (int r = 0; r < literals.length; r += 3) {
            area.setStyle(literals[r], literals[r + 1],
                    literals[r + 2] == LITERAL_COMMENT
                            ? "-fx-fill: " + COLOR_COMMENT + "; -fx-font-style: italic;"
                            : "-fx-fill: " + COLOR_STRING + ";");
        }
    }

    /** Совместимость со старым вызовом (универсальные правила). */
    static int[] findLiterals(String text) {
        return findLiterals(text, Language.PLAIN);
    }

    /**
     * Находит диапазоны {@code [start, end, тип, ...]} строк и комментариев
     * с учётом правил языка. Сначала используется Zig/JNI, при недоступности —
     * Java-реализация.
     */
    static int[] findLiterals(String text, Language language) {
        if (language == null) language = Language.PLAIN;
        int[] nativeRanges = NativeScanner.findLiterals(text, language);
        if (nativeRanges != null) return nativeRanges;
        return findLiteralsJava(text, language);
    }

    /** Java-фолбэк: сканер строк и комментариев. */
    static int[] findLiteralsJava(String text, Language language) {
        if (language == null) language = Language.PLAIN;
        IntRanges ranges = new IntRanges();
        int n = text.length();
        int i = 0;

        while (i < n) {
            // --- блочные комментарии ---
            boolean block = false;
            for (String[] pair : language.blockComments) {
                if (text.startsWith(pair[0], i)) {
                    int stop = language.nestedBlockComments
                            ? scanNestedBlock(text, i, pair[0], pair[1])
                            : scanBlock(text, i, pair[0], pair[1]);
                    ranges.add(i, stop, LITERAL_COMMENT);
                    i = stop;
                    block = true;
                    break;
                }
            }
            if (block) continue;

            // --- Rem-комментарии Basic / VBS ---
            if (language.remComments && isRemComment(text, i)) {
                int stop = lineEnd(text, i);
                ranges.add(i, stop, LITERAL_COMMENT);
                i = stop;
                continue;
            }

            // --- строчные комментарии ---
            String lineToken = null;
            for (String token : language.lineComments) {
                if (text.startsWith(token, i)) {
                    lineToken = token;
                    break;
                }
            }
            if (lineToken != null) {
                int stop = lineEnd(text, i);
                ranges.add(i, stop, LITERAL_COMMENT);
                i = stop;
                continue;
            }

            char c = text.charAt(i);

            // --- Zig: многострочные строки \\... (без экранирования) ---
            if (language.zigMultilineStrings && isLineStart(text, i)
                    && text.startsWith("\\\\", i)) {
                int stop = scanZigMultiline(text, i);
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }

            // --- тройные кавычки (Python, Kotlin, Scala, Groovy, C#, Java, GDScript) ---
            if (language.tripleQuotes
                    && (text.startsWith("\"\"\"", i) || text.startsWith("'''", i))) {
                String quote = text.substring(i, i + 3);
                int end = text.indexOf(quote, i + 3);
                int stop = end < 0 ? n : end + 3;
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }

            // --- C# verbatim: @"..." ---
            if (language.verbatimAtStrings && c == '@'
                    && i + 1 < n && text.charAt(i + 1) == '"') {
                int stop = scanVerbatim(text, i + 2);
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }

            // --- Rust/D raw strings: r"..." / r#"..."# / br"..." ---
            if (language.rawRStrings) {
                int stop = scanRawString(text, i);
                if (stop > i) {
                    ranges.add(i, stop, LITERAL_STRING);
                    i = stop;
                    continue;
                }
            }

            // --- C++ raw strings: R"delim(...)delim" ---
            if (language.cppRawStrings && text.startsWith("R\"", i)) {
                int stop = scanCppRawString(text, i);
                if (stop > i) {
                    ranges.add(i, stop, LITERAL_STRING);
                    i = stop;
                    continue;
                }
            }

            // --- Lua long strings: [[...]] / [=[...]=] ---
            if (language.luaLongStrings && c == '[') {
                int stop = scanLuaLongString(text, i);
                if (stop > i) {
                    ranges.add(i, stop, LITERAL_STRING);
                    i = stop;
                    continue;
                }
            }

            // --- обычные строки ---
            if (c == '"' && language.doubleQuoteStrings) {
                int stop = scanQuoted(text, i, '"', language.backslashEscape,
                        language.doubledQuoteEscape, false);
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }
            if (c == '\'' && language.singleQuoteStrings) {
                if (language.rustLifetimes && !looksLikeCharLiteral(text, i)) {
                    i++;
                    continue;
                }
                int stop = scanQuoted(text, i, '\'', language.backslashEscape,
                        language.doubledQuoteEscape, false);
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }
            if (c == '`' && language.backtickStrings) {
                int stop = scanQuoted(text, i, '`', language.backslashEscape, false, true);
                ranges.add(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }

            i++;
        }
        return ranges.toArray();
    }

    // ===================== СКАНЕРЫ СТРОК =====================

    private static int lineEnd(String text, int from) {
        int i = from;
        while (i < text.length() && text.charAt(i) != '\n') i++;
        return i;
    }

    private static int scanBlock(String text, int start, String open, String close) {
        int end = text.indexOf(close, start + open.length());
        return end < 0 ? text.length() : end + close.length();
    }

    /** Блочный комментарий, в котором открывающая последовательность вложена. */
    private static int scanNestedBlock(String text, int start, String open, String close) {
        int n = text.length();
        int depth = 1;
        int i = start + open.length();
        while (i < n) {
            if (text.startsWith(open, i)) {
                depth++;
                i += open.length();
            } else if (text.startsWith(close, i)) {
                depth--;
                i += close.length();
                if (depth == 0) return i;
            } else {
                i++;
            }
        }
        return n;
    }

    private static boolean isLineStart(String text, int index) {
        return index == 0 || text.charAt(index - 1) == '\n';
    }

    /** Многострочная строка Zig: каждая строка начинается с {@code \\}. */
    private static int scanZigMultiline(String text, int start) {
        int i = start;
        while (i < text.length()) {
            i = lineEnd(text, i);
            if (i >= text.length()) break;
            i++; // '\n'
            if (!text.startsWith("\\\\", i)) break;
        }
        return i;
    }

    private static boolean isRemComment(String text, int index) {
        int n = text.length();
        if (index + 3 > n || !text.regionMatches(true, index, "rem", 0, 3)) return false;
        if (index > 0 && isIdentifierPart(text.charAt(index - 1))) return false;
        return index + 3 >= n || !isIdentifierPart(text.charAt(index + 3));
    }

    private static boolean isIdentifierPart(char c) {
        return Character.isLetterOrDigit(c) || c == '_';
    }

    private static int scanQuoted(String text, int start, char quote,
                                  boolean backslashEscape, boolean doubledEscape,
                                  boolean allowNewline) {
        int n = text.length();
        int i = start + 1;
        while (i < n) {
            char c = text.charAt(i);
            if (backslashEscape && c == '\\' && i + 1 < n) {
                i += 2;
                continue;
            }
            if (c == quote) {
                if (doubledEscape && i + 1 < n && text.charAt(i + 1) == quote) {
                    i += 2;
                    continue;
                }
                return i + 1;
            }
            if (!allowNewline && c == '\n') return i;
            i++;
        }
        return n;
    }

    private static int scanVerbatim(String text, int start) {
        int n = text.length();
        int i = start;
        while (i < n) {
            if (text.charAt(i) == '"') {
                if (i + 1 < n && text.charAt(i + 1) == '"') {
                    i += 2;
                    continue;
                }
                return i + 1;
            }
            i++;
        }
        return n;
    }

    private static int scanRawString(String text, int start) {
        int n = text.length();
        int prefix = start;
        char c = text.charAt(start);

        if (c == 'b' || c == 'c') {
            if (start + 1 >= n || text.charAt(start + 1) != 'r') return -1;
            prefix = start + 1;
        } else if (c != 'r') {
            return -1;
        }

        if (start > 0 && isIdentifierPart(text.charAt(start - 1))) return -1;

        int i = prefix + 1;
        int hashes = 0;
        while (i < n && text.charAt(i) == '#') {
            hashes++;
            i++;
        }
        if (i >= n || text.charAt(i) != '"') return -1;

        String close = "\"" + "#".repeat(hashes);
        int end = text.indexOf(close, i + 1);
        return end < 0 ? n : end + close.length();
    }

    private static int scanCppRawString(String text, int start) {
        int n = text.length();
        int open = text.indexOf('(', start + 2);
        if (open < 0) return -1;

        String delimiter = text.substring(start + 2, open);
        if (delimiter.length() > 16
                || delimiter.indexOf('"') >= 0
                || delimiter.indexOf('\\') >= 0
                || delimiter.indexOf(' ') >= 0) {
            return -1;
        }

        String close = ")" + delimiter + "\"";
        int end = text.indexOf(close, open + 1);
        return end < 0 ? n : end + close.length();
    }

    private static int scanLuaLongString(String text, int start) {
        int n = text.length();
        int i = start + 1;
        int equals = 0;
        while (i < n && text.charAt(i) == '=') {
            equals++;
            i++;
        }
        if (i >= n || text.charAt(i) != '[') return -1;

        String close = "]" + "=".repeat(equals) + "]";
        int end = text.indexOf(close, i + 1);
        return end < 0 ? n : end + close.length();
    }

    private static boolean looksLikeCharLiteral(String text, int start) {
        int n = text.length();
        int limit = Math.min(n - 1, start + 6);
        for (int i = start + 1; i <= limit; i++) {
            char c = text.charAt(i);
            if (c == '\n') return false;
            if (c == '\'' && i > start + 1) return true;
        }
        return false;
    }

    // ===================== ПОДСВЕТКА =====================

    private static void highlightFunctions(InlineCssTextArea area, String text,
                                           Language language, int[] literals) {
        Matcher matcher = language.functionsPattern().matcher(text);
        while (matcher.find()) {
            String name = matcher.group(1);
            if (language.isKeyword(name)) continue;

            int start = matcher.start(1);
            int end = matcher.end(1);
            if (overlaps(start, end, literals)) continue;

            area.setStyle(start, end, "-fx-fill: " + COLOR_FUNCTION + ";");
        }
    }

    private static void highlight(InlineCssTextArea area, String text, Pattern pattern,
                                  String color, String fontWeight, int[] literals) {
        highlight(area, text, pattern, 0, color, fontWeight, literals);
    }

    private static void highlight(InlineCssTextArea area, String text, Pattern pattern,
                                  int group, String color, String fontWeight, int[] literals) {
        Matcher matcher = pattern.matcher(text);
        while (matcher.find()) {
            int start = matcher.start(group);
            int end = matcher.end(group);
            if (start < 0 || end <= start) continue;
            if (overlaps(start, end, literals)) continue;
            area.setStyle(start, end,
                    "-fx-fill: " + color + "; -fx-font-weight: " + fontWeight + ";");
        }
    }

    private static boolean overlaps(int start, int end, int[] literals) {
        // Диапазоны отсортированы и не пересекаются: двоичный поиск вместо
        // линейного прохода по всем строкам/комментариям на каждый токен.
        int low = 0;
        int high = literals.length / 3 - 1;
        while (low <= high) {
            int middle = low + (high - low) / 2;
            int rangeStart = literals[middle * 3];
            int rangeEnd = literals[middle * 3 + 1];
            if (rangeEnd <= start) {
                low = middle + 1;
            } else if (rangeStart >= end) {
                high = middle - 1;
            } else {
                return true;
            }
        }
        return false;
    }

    /** Компактный построитель массива троек без boxing и List&lt;int[]&gt;. */
    private static final class IntRanges {
        private int[] data = new int[48];
        private int size;

        void add(int start, int end, int type) {
            if (size + 3 > data.length) {
                data = Arrays.copyOf(data, data.length * 2);
            }
            data[size] = start;
            data[size + 1] = end;
            data[size + 2] = type;
            size += 3;
        }

        int[] toArray() {
            return Arrays.copyOf(data, size);
        }
    }
}
