// Iron IDE native scanner.
//
// This is the hot path that used to be implemented three times in Java:
// literals for syntax highlighting, block frames and the minimap.  It scans
// the UTF-16 text in place, so returned offsets are Java String offsets.

const std = @import("std");
const jni = @import("jni.zig");

const allocator = std.heap.page_allocator;

const LITERAL_STRING: u32 = 0;
const LITERAL_COMMENT: u32 = 1;

const F_REM_COMMENTS: u32 = 1 << 0;
const F_TRIPLE_QUOTES: u32 = 1 << 1;
const F_VERBATIM_AT: u32 = 1 << 2;
const F_RAW_R: u32 = 1 << 3;
const F_CPP_RAW: u32 = 1 << 4;
const F_LUA_LONG: u32 = 1 << 5;
const F_DOUBLE_QUOTE: u32 = 1 << 6;
const F_SINGLE_QUOTE: u32 = 1 << 7;
const F_BACKTICK: u32 = 1 << 8;
const F_BACKSLASH_ESCAPE: u32 = 1 << 9;
const F_DOUBLED_QUOTE_ESCAPE: u32 = 1 << 10;
const F_RUST_LIFETIMES: u32 = 1 << 11;
const F_ZIG_MULTILINE: u32 = 1 << 12;
const F_NESTED_BLOCK: u32 = 1 << 13;

const OOP_WORDS = [_][]const u8{
    "class",     "struct",    "enum",      "interface", "trait",
    "object",    "record",    "union",     "protocol",  "impl",
    "module",    "namespace", "extension", "mixin",     "template",
};

const NOT_FUNCTION = [_][]const u8{
    "if",       "for",       "foreach",   "while",      "switch",
    "catch",    "synchronized", "lock",   "return",     "new",
    "throw",    "else",      "do",        "try",        "case",
    "using",    "sizeof",    "typeof",    "alignof",    "decltype",
    "static_assert", "assert", "defined", "template",   "requires",
    "when",     "select",    "go",        "defer",      "delete",
    "await",    "yield",     "super",     "this",
};

const Token = struct {
    bytes: []const u8,
};

const Config = struct {
    flags: u32 = 0,
    block_opens: [8]Token = undefined,
    block_closes: [8]Token = undefined,
    block_count: usize = 0,
    line_tokens: [8]Token = undefined,
    line_count: usize = 0,
};

const IntBuffer = struct {
    data: []u32,
    len: usize = 0,

    fn init(capacity: usize) !IntBuffer {
        const cap = if (capacity < 16) 16 else capacity;
        return .{ .data = try allocator.alloc(u32, cap) };
    }

    fn deinit(self: *IntBuffer) void {
        allocator.free(self.data);
    }

    fn ensure(self: *IntBuffer, extra: usize) !void {
        const need = self.len + extra;
        if (need <= self.data.len) return;

        var capacity = self.data.len;
        while (capacity < need) capacity *= 2;

        const next = try allocator.alloc(u32, capacity);
        @memcpy(next[0..self.len], self.data[0..self.len]);
        allocator.free(self.data);
        self.data = next;
    }

    fn append(self: *IntBuffer, value: u32) !void {
        try self.ensure(1);
        self.data[self.len] = value;
        self.len += 1;
    }

    fn appendRange(self: *IntBuffer, start: usize, end: usize, kind: u32) !void {
        try self.ensure(3);
        self.data[self.len] = @intCast(start);
        self.data[self.len + 1] = @intCast(end);
        self.data[self.len + 2] = kind;
        self.len += 3;
    }

    fn appendBlock(self: *IntBuffer, start: usize, end: usize, oop: bool) !void {
        try self.ensure(3);
        self.data[self.len] = @intCast(start);
        self.data[self.len + 1] = @intCast(end);
        self.data[self.len + 2] = if (oop) 1 else 0;
        self.len += 3;
    }

    fn slice(self: *const IntBuffer) []const u32 {
        return self.data[0..self.len];
    }
};

// ===================== JNI helpers =====================

fn stringLength(env: [*c]jni.JNIEnv, value: jni.jstring) ?usize {
    if (value == null) return null;
    const length = env.*.*.GetStringLength.?(env, value);
    if (length < 0) return null;
    return @intCast(length);
}

fn copyConfig(env: [*c]jni.JNIEnv, array: jni.jbyteArray, dest: []u8) ?usize {
    if (array == null) return null;
    const raw_length = env.*.*.GetArrayLength.?(env, array);
    if (raw_length < 0) return null;
    const length: usize = @intCast(raw_length);
    if (length > dest.len) return null;

    var is_copy: jni.jboolean = 0;
    const elements = env.*.*.GetByteArrayElements.?(env, array, &is_copy);
    if (elements == null) return null;
    defer env.*.*.ReleaseByteArrayElements.?(env, array, elements, jni.JNI_ABORT);

    const source = @as([*]const u8, @ptrCast(elements))[0..length];
    @memcpy(dest[0..length], source);
    return length;
}

fn toJavaIntArray(env: [*c]jni.JNIEnv, values: []const u32) jni.jintArray {
    const length: jni.jsize = @intCast(values.len);
    const result = env.*.*.NewIntArray.?(env, length);
    if (result == null) return null;
    const pointer: [*c]const jni.jint = @ptrCast(values.ptr);
    env.*.*.SetIntArrayRegion.?(env, result, 0, length, pointer);
    return result;
}

// ===================== Config parsing =====================

fn readU16BE(bytes: []const u8, position: *usize) ?u16 {
    if (position.* + 2 > bytes.len) return null;
    const value = (@as(u16, bytes[position.*]) << 8) |
        @as(u16, bytes[position.* + 1]);
    position.* += 2;
    return value;
}

fn readU32BE(bytes: []const u8, position: *usize) ?u32 {
    if (position.* + 4 > bytes.len) return null;
    const value = (@as(u32, bytes[position.*]) << 24) |
        (@as(u32, bytes[position.* + 1]) << 16) |
        (@as(u32, bytes[position.* + 2]) << 8) |
        @as(u32, bytes[position.* + 3]);
    position.* += 4;
    return value;
}

fn readToken(bytes: []const u8, position: *usize) ?Token {
    const length = readU16BE(bytes, position) orelse return null;
    const start = position.*;
    const end = start + @as(usize, length);
    if (end > bytes.len) return null;
    position.* = end;
    return .{ .bytes = bytes[start..end] };
}

fn parseConfig(bytes: []const u8, config: *Config) bool {
    var position: usize = 0;

    config.flags = readU32BE(bytes, &position) orelse return false;

    const block_count = readU16BE(bytes, &position) orelse return false;
    if (block_count > config.block_opens.len) return false;
    config.block_count = block_count;
    var i: usize = 0;
    while (i < block_count) : (i += 1) {
        config.block_opens[i] = readToken(bytes, &position) orelse return false;
        config.block_closes[i] = readToken(bytes, &position) orelse return false;
    }

    const line_count = readU16BE(bytes, &position) orelse return false;
    if (line_count > config.line_tokens.len) return false;
    config.line_count = line_count;
    i = 0;
    while (i < line_count) : (i += 1) {
        config.line_tokens[i] = readToken(bytes, &position) orelse return false;
    }

    return true;
}

// ===================== Text helpers =====================

fn startsWith(text: []const u16, at: usize, token: []const u8) bool {
    if (at + token.len > text.len) return false;
    for (token, 0..) |byte, offset| {
        if (text[at + offset] != @as(u16, byte)) return false;
    }
    return true;
}

fn indexOfToken(text: []const u16, from: usize, token: []const u8) ?usize {
    if (token.len == 0) return from;
    if (from >= text.len) return null;

    const first = @as(u16, token[0]);
    var i = from;
    while (i + token.len <= text.len) : (i += 1) {
        if (text[i] != first) continue;
        var matches = true;
        for (token[1..], 1..) |byte, offset| {
            if (text[i + offset] != @as(u16, byte)) {
                matches = false;
                break;
            }
        }
        if (matches) return i;
    }
    return null;
}

fn indexOfChar(text: []const u16, from: usize, ch: u16) ?usize {
    var i = from;
    while (i < text.len) : (i += 1) {
        if (text[i] == ch) return i;
    }
    return null;
}

fn lineEnd(text: []const u16, from: usize) usize {
    var i = from;
    while (i < text.len and text[i] != '\n') : (i += 1) {}
    return i;
}

fn isLineStart(text: []const u16, index: usize) bool {
    return index == 0 or text[index - 1] == '\n';
}

/// Блочный комментарий, в котором открывающая последовательность вложена
/// (например, комментарии Zig). Возвращает позицию сразу после последнего
/// закрывающего токена или конец текста, если комментарий не закрыт.
fn indexOfNestedToken(text: []const u16, from: usize,
    open: []const u8, close: []const u8) usize
{
    var depth: usize = 1;
    var i = from;
    while (i < text.len) {
        if (startsWith(text, i, open)) {
            depth += 1;
            i += open.len;
            continue;
        }
        if (startsWith(text, i, close)) {
            depth -= 1;
            i += close.len;
            if (depth == 0) return i;
            continue;
        }
        i += 1;
    }
    return text.len;
}

/// Многострочная строка Zig: каждая её строка начинается с `\\`,
/// экранирование внутри не не работает.
fn scanZigMultiline(text: []const u16, start: usize) usize {
    var i = start;
    while (i < text.len) {
        i = lineEnd(text, i);
        if (i >= text.len) break;
        i += 1; // '\n'
        if (!startsWith(text, i, "\\\\")) break;
    }
    return i;
}

fn isAsciiLetter(ch: u16) bool {
    return (ch >= 'A' and ch <= 'Z') or (ch >= 'a' and ch <= 'z');
}

fn isIdentifierPart(ch: u16) bool {
    if (isAsciiLetter(ch)) return true;
    if (ch >= '0' and ch <= '9') return true;
    if (ch == '_') return true;
    // Surrogate halves (emoji and other astral characters) are not word
    // characters for Java's \b/\w, so do not glue them to identifiers.
    if (ch >= 0xD800 and ch <= 0xDFFF) return false;
    return ch >= 0x80;
}

fn isIdentifierStart(ch: u16) bool {
    return isAsciiLetter(ch) or ch == '_';
}

fn isAsciiIdentifierPart(ch: u16) bool {
    if (isAsciiLetter(ch)) return true;
    if (ch >= '0' and ch <= '9') return true;
    return ch == '_';
}

fn isAsciiWordChar(ch: u16) bool {
    return isAsciiLetter(ch) or (ch >= '0' and ch <= '9') or ch == '_';
}

// The Java regexes in BlockFrames use \b without UNICODE_CHARACTER_CLASS,
// so their word boundary is ASCII-only even though the literal scanner's
// boundary check uses Character.isLetterOrDigit (Unicode).
fn isWordChar(ch: u16) bool {
    return isAsciiWordChar(ch);
}

fn isWhitespace(ch: u16) bool {
    return ch == ' ' or ch == '\t' or ch == '\n' or ch == '\r' or
        ch == 0x0b or ch == 0x0c or ch == 0x1680 or
        (ch >= 0x2000 and ch <= 0x200a) or ch == 0x2028 or ch == 0x2029 or
        ch == 0x202f or ch == 0x205f or ch == 0x3000;
}

fn eqlAscii(value: []const u16, ascii: []const u8) bool {
    if (value.len != ascii.len) return false;
    for (ascii, 0..) |byte, i| {
        if (value[i] != @as(u16, byte)) return false;
    }
    return true;
}

fn isRemComment(text: []const u16, index: usize) bool {
    if (index + 3 > text.len) return false;
    const r = text[index] | 0x20;
    const e = text[index + 1] | 0x20;
    const m = text[index + 2] | 0x20;
    if (r != 'r' or e != 'e' or m != 'm') return false;
    if (index > 0 and isIdentifierPart(text[index - 1])) return false;
    return index + 3 >= text.len or !isIdentifierPart(text[index + 3]);
}

fn scanQuoted(text: []const u16, start: usize, quote: u16,
    backslash_escape: bool, doubled_escape: bool, allow_newline: bool) usize {
    var i = start + 1;
    while (i < text.len) {
        const ch = text[i];
        if (backslash_escape and ch == '\\' and i + 1 < text.len) {
            i += 2;
            continue;
        }
        if (ch == quote) {
            if (doubled_escape and i + 1 < text.len and text[i + 1] == quote) {
                i += 2;
                continue;
            }
            return i + 1;
        }
        if (!allow_newline and ch == '\n') return i;
        i += 1;
    }
    return text.len;
}

fn scanVerbatim(text: []const u16, start: usize) usize {
    var i = start;
    while (i < text.len) : (i += 1) {
        if (text[i] == '"') {
            if (i + 1 < text.len and text[i + 1] == '"') {
                i += 1;
                continue;
            }
            return i + 1;
        }
    }
    return text.len;
}

fn scanRawString(text: []const u16, start: usize) ?usize {
    var prefix = start;
    const first = text[start];

    if (first == 'b' or first == 'c') {
        if (start + 1 >= text.len or text[start + 1] != 'r') return null;
        prefix = start + 1;
    } else if (first != 'r') {
        return null;
    }

    if (start > 0 and isIdentifierPart(text[start - 1])) return null;

    var i = prefix + 1;
    var hashes: usize = 0;
    while (i < text.len and text[i] == '#') {
        hashes += 1;
        i += 1;
    }
    if (i >= text.len or text[i] != '"') return null;

    var j = i + 1;
    while (j < text.len) : (j += 1) {
        if (text[j] != '"') continue;

        var matches = true;
        var k: usize = 0;
        while (k < hashes) : (k += 1) {
            if (j + 1 + k >= text.len or text[j + 1 + k] != '#') {
                matches = false;
                break;
            }
        }
        if (matches) return j + 1 + hashes;
    }
    return text.len;
}

fn scanCppRawString(text: []const u16, start: usize) ?usize {
    const open = indexOfChar(text, start + 2, '(') orelse return null;
    const delimiter = text[start + 2 .. open];
    if (delimiter.len > 16) return null;
    for (delimiter) |ch| {
        if (ch == '"' or ch == '\\' or ch == ' ') return null;
    }

    var j = open + 1;
    while (j < text.len) : (j += 1) {
        if (text[j] != ')') continue;

        var matches = true;
        var k: usize = 0;
        while (k < delimiter.len) : (k += 1) {
            if (j + 1 + k >= text.len or text[j + 1 + k] != delimiter[k]) {
                matches = false;
                break;
            }
        }
        if (!matches) continue;
        if (j + 1 + delimiter.len >= text.len) continue;
        if (text[j + 1 + delimiter.len] == '"') return j + 2 + delimiter.len;
    }
    return text.len;
}

fn scanLuaLongString(text: []const u16, start: usize) ?usize {
    var i = start + 1;
    var equals: usize = 0;
    while (i < text.len and text[i] == '=') {
        equals += 1;
        i += 1;
    }
    if (i >= text.len or text[i] != '[') return null;

    var j = i + 1;
    while (j < text.len) : (j += 1) {
        if (text[j] != ']') continue;

        var matches = true;
        var k: usize = 0;
        while (k < equals) : (k += 1) {
            if (j + 1 + k >= text.len or text[j + 1 + k] != '=') {
                matches = false;
                break;
            }
        }
        if (!matches) continue;
        if (j + 1 + equals >= text.len) continue;
        if (text[j + 1 + equals] == ']') return j + 2 + equals;
    }
    return text.len;
}

fn looksLikeCharLiteral(text: []const u16, start: usize) bool {
    if (text.len == 0) return false;
    const limit = @min(text.len - 1, start + 6);
    var i = start + 1;
    while (i <= limit) : (i += 1) {
        const ch = text[i];
        if (ch == '\n') return false;
        if (ch == '\'' and i > start + 1) return true;
    }
    return false;
}

// ===================== Literals =====================

fn scanLiterals(text: []const u16, config: *const Config, ranges: *IntBuffer) !void {
    var i: usize = 0;
    while (i < text.len) {
        var block_matched = false;
        var block_index: usize = 0;
        while (block_index < config.block_count) : (block_index += 1) {
            const open = config.block_opens[block_index].bytes;
            if (!startsWith(text, i, open)) continue;

            const close = config.block_closes[block_index].bytes;
            const stop = if ((config.flags & F_NESTED_BLOCK) != 0)
                indexOfNestedToken(text, i + open.len, open, close)
            else if (indexOfToken(text, i + open.len, close)) |end|
                end + close.len
            else
                text.len;
            try ranges.appendRange(i, stop, LITERAL_COMMENT);
            i = stop;
            block_matched = true;
            break;
        }
        if (block_matched) continue;

        if ((config.flags & F_REM_COMMENTS) != 0 and isRemComment(text, i)) {
            const stop = lineEnd(text, i);
            try ranges.appendRange(i, stop, LITERAL_COMMENT);
            i = stop;
            continue;
        }

        var line_matched = false;
        var line_index: usize = 0;
        while (line_index < config.line_count) : (line_index += 1) {
            if (!startsWith(text, i, config.line_tokens[line_index].bytes)) continue;
            const stop = lineEnd(text, i);
            try ranges.appendRange(i, stop, LITERAL_COMMENT);
            i = stop;
            line_matched = true;
            break;
        }
        if (line_matched) continue;

        const ch = text[i];

        if ((config.flags & F_ZIG_MULTILINE) != 0 and
            isLineStart(text, i) and startsWith(text, i, "\\\\"))
        {
            const stop = scanZigMultiline(text, i);
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        if ((config.flags & F_TRIPLE_QUOTES) != 0 and
            (startsWith(text, i, "\"\"\"") or startsWith(text, i, "'''")))
        {
            const quote: []const u8 = if (text[i] == '"') "\"\"\"" else "'''";
            const stop = if (indexOfToken(text, i + 3, quote)) |end|
                end + 3
            else
                text.len;
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        if ((config.flags & F_VERBATIM_AT) != 0 and ch == '@' and
            i + 1 < text.len and text[i + 1] == '"')
        {
            const stop = scanVerbatim(text, i + 2);
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        if ((config.flags & F_RAW_R) != 0) {
            if (scanRawString(text, i)) |stop| {
                try ranges.appendRange(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }
        }

        if ((config.flags & F_CPP_RAW) != 0 and startsWith(text, i, "R\"")) {
            if (scanCppRawString(text, i)) |stop| {
                try ranges.appendRange(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }
        }

        if ((config.flags & F_LUA_LONG) != 0 and ch == '[') {
            if (scanLuaLongString(text, i)) |stop| {
                try ranges.appendRange(i, stop, LITERAL_STRING);
                i = stop;
                continue;
            }
        }

        if (ch == '"' and (config.flags & F_DOUBLE_QUOTE) != 0) {
            const stop = scanQuoted(text, i, '"',
                (config.flags & F_BACKSLASH_ESCAPE) != 0,
                (config.flags & F_DOUBLED_QUOTE_ESCAPE) != 0,
                false);
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        if (ch == '\'' and (config.flags & F_SINGLE_QUOTE) != 0) {
            if ((config.flags & F_RUST_LIFETIMES) != 0 and
                !looksLikeCharLiteral(text, i))
            {
                i += 1;
                continue;
            }
            const stop = scanQuoted(text, i, '\'',
                (config.flags & F_BACKSLASH_ESCAPE) != 0,
                (config.flags & F_DOUBLED_QUOTE_ESCAPE) != 0,
                false);
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        if (ch == '`' and (config.flags & F_BACKTICK) != 0) {
            const stop = scanQuoted(text, i, '`',
                (config.flags & F_BACKSLASH_ESCAPE) != 0, false, true);
            try ranges.appendRange(i, stop, LITERAL_STRING);
            i = stop;
            continue;
        }

        i += 1;
    }
}

// ===================== Blocks =====================

fn firstNonSpace(text: []const u16, from: usize, to: usize) usize {
    var i = from;
    while (i < to) : (i += 1) {
        if (!isWhitespace(text[i])) return i;
    }
    return from;
}

fn matchBrace(text: []const u16, open: usize) ?usize {
    var depth: i32 = 0;
    var i = open;
    while (i < text.len) : (i += 1) {
        if (text[i] == '{') {
            depth += 1;
        } else if (text[i] == '}') {
            depth -= 1;
            if (depth == 0) return i;
        }
    }
    return null;
}

fn paragraphOf(line_starts: []const u32, offset: usize) usize {
    if (line_starts.len == 0) return 0;
    var low: usize = 0;
    var high: usize = line_starts.len - 1;
    var answer: usize = 0;
    while (low <= high) {
        const middle = low + (high - low) / 2;
        if (line_starts[middle] <= offset) {
            answer = middle;
            if (middle == high) break;
            low = middle + 1;
        } else {
            if (middle == 0) break;
            high = middle - 1;
        }
    }
    return answer;
}

fn containsOopHeader(header: []const u16) bool {
    var i: usize = 0;
    while (i < header.len) {
        while (i < header.len and !isWordChar(header[i])) : (i += 1) {}
        const start = i;
        while (i < header.len and isWordChar(header[i])) : (i += 1) {}
        if (i == start) continue;

        const word = header[start..i];
        for (OOP_WORDS) |candidate| {
            if (eqlAscii(word, candidate)) return true;
        }
    }
    return false;
}

fn parenDepth(text: []const u16, end: usize) i32 {
    var depth: i32 = 0;
    var i: usize = 0;
    while (i < end) : (i += 1) {
        if (text[i] == '(') depth += 1;
        if (text[i] == ')') depth -= 1;
    }
    return depth;
}

fn isNotFunction(name: []const u16) bool {
    for (NOT_FUNCTION) |candidate| {
        if (eqlAscii(name, candidate)) return true;
    }
    return false;
}

fn newBefore(header: []const u16, name_start: usize) bool {
    var end = name_start;
    while (end > 0 and isWhitespace(header[end - 1])) : (end -= 1) {}
    var start = end;
    while (start > 0 and isWordChar(header[start - 1])) : (start -= 1) {}
    if (start == end) return false;
    if (!eqlAscii(header[start..end], "new")) return false;
    return start == 0 or !isWordChar(header[start - 1]);
}

fn isFunctionHeader(header: []const u16) bool {
    var i: usize = 0;
    while (i < header.len) {
        const ch = header[i];
        if (!isIdentifierStart(ch)) {
            i += 1;
            continue;
        }

        const name_start = i;
        if (name_start > 0 and isAsciiWordChar(header[name_start - 1])) {
            i += 1;
            continue;
        }
        i += 1;
        while (i < header.len and isAsciiIdentifierPart(header[i])) : (i += 1) {}
        const name_end = i;

        var after = i;
        while (after < header.len and (header[after] == ' ' or header[after] == '\t')) {
            after += 1;
        }
        if (after >= header.len or header[after] != '(') continue;

        if (isNotFunction(header[name_start..name_end])) continue;
        if (parenDepth(header, name_start) != 0) continue;

        var has_equals = false;
        var before_index: usize = 0;
        while (before_index < name_start) : (before_index += 1) {
            if (header[before_index] == '=') {
                has_equals = true;
                break;
            }
        }
        if (has_equals) continue;
        if (newBefore(header, name_start)) continue;

        var previous = name_start;
        while (previous > 0 and isWhitespace(header[previous - 1])) : (previous -= 1) {}
        if (previous > 0 and header[previous - 1] == '.') continue;

        if (indexOfChar(header, after + 1, ')') == null) continue;
        return true;
    }
    return false;
}

fn detectBlocks(text: []const u16, config: *const Config, blocks: *IntBuffer) !void {
    if (text.len == 0) return;

    var ranges = try IntBuffer.init(64);
    defer ranges.deinit();
    try scanLiterals(text, config, &ranges);

    var masked_owned: ?[]u16 = null;
    defer if (masked_owned) |memory| allocator.free(memory);

    var masked: []const u16 = text;
    if (ranges.len != 0) {
        const memory = try allocator.alloc(u16, text.len);
        @memcpy(memory, text);
        var index: usize = 0;
        while (index < ranges.len) : (index += 3) {
            const start: usize = @intCast(ranges.data[index]);
            const end: usize = @intCast(ranges.data[index + 1]);
            var i = start;
            while (i < end) : (i += 1) {
                if (memory[i] != '\n') memory[i] = ' ';
            }
        }
        masked_owned = memory;
        masked = memory;
    }

    var line_starts = try IntBuffer.init(64);
    defer line_starts.deinit();
    try line_starts.append(0);
    for (masked, 0..) |ch, i| {
        if (ch == '\n') try line_starts.append(@intCast(i + 1));
    }

    var statement_start: usize = 0;
    var i: usize = 0;
    while (i < masked.len) : (i += 1) {
        const ch = masked[i];
        if (ch == ';' or ch == '}') {
            statement_start = i + 1;
        } else if (ch == '{') {
            const header_start = firstNonSpace(masked, statement_start, i);
            const header = masked[statement_start..i];
            const oop = containsOopHeader(header);
            const function = !oop and isFunctionHeader(header);

            if (oop or function) {
                const close = matchBrace(masked, i);
                const end_offset = if (close) |value| value else masked.len - 1;
                const start_paragraph = paragraphOf(line_starts.slice(), header_start);
                const end_paragraph = paragraphOf(line_starts.slice(), end_offset);
                if (end_paragraph >= start_paragraph) {
                    try blocks.appendBlock(start_paragraph, end_paragraph, oop);
                }
            }
            statement_start = i + 1;
        }
    }
}

// ===================== JNI entry points =====================

export fn Java_app_NativeScanner_findLiterals0(
    env: [*c]jni.JNIEnv,
    cls: jni.jclass,
    text_value: jni.jstring,
    config_value: jni.jbyteArray,
) jni.jintArray {
    _ = cls;

    var config_buffer: [1024]u8 = undefined;
    const config_length = copyConfig(env, config_value, &config_buffer) orelse return null;
    var config: Config = .{};
    if (!parseConfig(config_buffer[0..config_length], &config)) return null;

    const length = stringLength(env, text_value) orelse return null;
    if (length == 0) {
        return toJavaIntArray(env, &.{});
    }

    var ranges = IntBuffer.init(64) catch return null;
    defer ranges.deinit();

    var is_copy: jni.jboolean = 0;
    const characters = env.*.*.GetStringCritical.?(env, text_value, &is_copy);
    if (characters == null) return null;
    const text = @as([*]const u16, @ptrCast(characters))[0..length];
    const scan_result = scanLiterals(text, &config, &ranges);
    env.*.*.ReleaseStringCritical.?(env, text_value, characters);
    scan_result catch return null;

    return toJavaIntArray(env, ranges.slice());
}

export fn Java_app_NativeScanner_detectBlocks0(
    env: [*c]jni.JNIEnv,
    cls: jni.jclass,
    text_value: jni.jstring,
    config_value: jni.jbyteArray,
) jni.jintArray {
    _ = cls;

    var config_buffer: [1024]u8 = undefined;
    const config_length = copyConfig(env, config_value, &config_buffer) orelse return null;
    var config: Config = .{};
    if (!parseConfig(config_buffer[0..config_length], &config)) return null;

    const length = stringLength(env, text_value) orelse return null;
    if (length == 0) {
        return toJavaIntArray(env, &.{});
    }

    var blocks = IntBuffer.init(32) catch return null;
    defer blocks.deinit();

    var is_copy: jni.jboolean = 0;
    const characters = env.*.*.GetStringCritical.?(env, text_value, &is_copy);
    if (characters == null) return null;
    const text = @as([*]const u16, @ptrCast(characters))[0..length];
    const scan_result = detectBlocks(text, &config, &blocks);
    env.*.*.ReleaseStringCritical.?(env, text_value, characters);
    scan_result catch return null;

    return toJavaIntArray(env, blocks.slice());
}
