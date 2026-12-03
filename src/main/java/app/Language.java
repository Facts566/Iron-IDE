package app;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.LinkedHashSet;
import java.util.regex.Pattern;

/**
 * Описание языка: расширения файлов, правила комментариев/строк,
 * ключевые слова, типы и шаблоны чисел.
 *
 * <p>Поддерживаются: Python, Java, JavaScript/TypeScript, C#, Rust, Zig, D,
 * C/C++, Go, Groovy, Scala, Kotlin, Lua, Basic, VBS, GDScript, Assembler и
 * Pascal. Язык определяется по расширению открытого файла.</p>
 */
final class Language {

    // ===================== ЭКЗЕМПЛЯРЫ ЯЗЫКОВ =====================

    static final Language PLAIN;
    static final Language PYTHON;
    static final Language JAVA;
    static final Language JAVASCRIPT;
    static final Language CSHARP;
    static final Language RUST;
    static final Language ZIG;
    static final Language D;
    static final Language CPP;
    static final Language GO;
    static final Language GROOVY;
    static final Language SCALA;
    static final Language KOTLIN;
    static final Language LUA;
    static final Language BASIC;
    static final Language VBS;
    static final Language GDSCRIPT;
    static final Language ASSEMBLER;
    static final Language PASCAL;

    private static final List<Language> ALL = new ArrayList<>();

    // ===================== ШАБЛОНЫ ЧИСЕЛ =====================

    private static final String NUM_COMMON =
            "(?<![\\w$])(?:0[xX][0-9a-fA-F_]+|0[bB][01_]+|0[oO][0-7_]+" +
            "|(?:\\d[\\d_]*(?:\\.[\\d_]*)?|\\.[\\d_]+)(?:[eE][+-]?\\d+)?)" +
            "(?:[fFdDlLuUjJ]{1,3}|usize|isize|[iu](?:8|16|32|64|128))?";

    private static final String NUM_ZIG =
            "(?<![\\w$])(?:0[xX][0-9a-fA-F_]+(?:\\.[0-9a-fA-F_]*)?[pP][+-]?[0-9_]+" +
            "|0[xX][0-9a-fA-F_]+|0[bB][01_]+|0[oO][0-7_]+" +
            "|(?:\\d[\\d_]*(?:\\.[\\d_]*)?|\\.[\\d_]+)(?:[eE][+-]?\\d+)?)" +
            "(?:[fF](?:16|32|64|80|128)|[iu](?:8|16|32|64|128)|[iu]size)?" +
            "(?![\\w$])";

    private static final String NUM_ASSEMBLER =
            "(?<![\\w])(?:0[xX][0-9A-Fa-f]+|\\$[0-9A-Fa-f]+|[0-9][0-9A-Fa-f]*[hH]" +
            "|[01]+[bByY]|[0-7]+[oOqQ]|\\d+)(?![\\w])";

    private static final String NUM_BASIC =
            "(?<![\\w])(?:&[Hh][0-9A-Fa-f]+|&[Oo][0-7]+|&[Bb][01]+" +
            "|\\d+(?:\\.\\d+)?(?:[eE][+-]?\\d+)?)(?![\\w])";

    private static final String NUM_PASCAL =
            "(?<![\\w])(?:\\$[0-9A-Fa-f]+|%[01]+|&[0-7]+" +
            "|\\d+(?:\\.\\d+)?(?:[eE][+-]?\\d+)?)(?![\\w])";

    // ===================== ПОЛЯ =====================

    final String displayName;
    final String[] extensions;
    final String[] lineComments;
    final String[][] blockComments;

    final boolean doubleQuoteStrings;
    final boolean singleQuoteStrings;
    final boolean backtickStrings;
    final boolean tripleQuotes;
    final boolean rustLifetimes;
    final boolean verbatimAtStrings;
    final boolean rawRStrings;
    final boolean luaLongStrings;
    final boolean cppRawStrings;
    final boolean doubledQuoteEscape;
    final boolean backslashEscape;
    final boolean remComments;
    final boolean caseInsensitive;
    final boolean capitalizedTypes;
    final boolean zigMultilineStrings;
    final boolean nestedBlockComments;

    private final Set<String> keywords;
    private final Set<String> types;
    /** Дополнительные имена для автодополнения, которых нет в ключевых словах. */
    private Set<String> completionExtras = Set.of();
    final String numberRegex;
    final String preprocessorRegex;
    final String annotationRegex;
    final String labelRegex;
    final String directiveRegex;

    private Pattern functionsPattern;
    private Pattern keywordsPattern;
    private Pattern typesPattern;
    private Pattern numbersPattern;
    private Pattern labelPattern;
    private Pattern directivePattern;
    private Set<String> completionWords;

    private Language(Builder b) {
        this.displayName = b.displayName;
        this.extensions = b.extensions.toArray(new String[0]);
        this.lineComments = b.lineComments.toArray(new String[0]);
        this.blockComments = b.blockComments.toArray(new String[0][]);
        this.doubleQuoteStrings = b.doubleQuoteStrings;
        this.singleQuoteStrings = b.singleQuoteStrings;
        this.backtickStrings = b.backtickStrings;
        this.tripleQuotes = b.tripleQuotes;
        this.rustLifetimes = b.rustLifetimes;
        this.verbatimAtStrings = b.verbatimAtStrings;
        this.rawRStrings = b.rawRStrings;
        this.luaLongStrings = b.luaLongStrings;
        this.cppRawStrings = b.cppRawStrings;
        this.doubledQuoteEscape = b.doubledQuoteEscape;
        this.backslashEscape = b.backslashEscape;
        this.remComments = b.remComments;
        this.caseInsensitive = b.caseInsensitive;
        this.capitalizedTypes = b.capitalizedTypes;
        this.zigMultilineStrings = b.zigMultilineStrings;
        this.nestedBlockComments = b.nestedBlockComments;
        this.keywords = b.keywords;
        this.types = b.types;
        this.numberRegex = b.numberRegex;
        this.preprocessorRegex = b.preprocessorRegex;
        this.annotationRegex = b.annotationRegex;
        this.labelRegex = b.labelRegex;
        this.directiveRegex = b.directiveRegex;
    }

    static {
        // ---- Универсальный (для неизвестных расширений) ----
        PLAIN = new Builder("Plain")
                .extensions()
                .lineComments("//", "#")
                .blockComment("/*", "*/")
                .keywords(
                        "abstract alias as assert async await auto break case catch class const " +
                        "continue def default del delegate do elif else end enum export extends " +
                        "false final finally fn for foreach from func function goto if impl " +
                        "implements import in interface internal is lambda let loop match module " +
                        "namespace new nil none not null object operator or override package " +
                        "private protected public raise record ref repeat return self sealed " +
                        "select static struct super switch synchronized then this throw trait " +
                        "true try type typename typeof union use using val var virtual void " +
                        "volatile when where while with yield")
                .types(
                        "bool boolean byte char double float int integer long number object " +
                        "short string symbol uint ulong unsigned var")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .preprocessor("(?m)^\\s*#\\s*[A-Za-z_]\\w*")
                .build();

        // ---- Python ----
        PYTHON = new Builder("Python")
                .extensions(".py", ".pyw", ".pyi")
                .lineComments("#")
                .tripleQuotes()
                .keywords(
                        "False None True and as assert async await break class continue def " +
                        "del elif else except finally for from global if import in is lambda " +
                        "nonlocal not or pass raise return try while with yield match case")
                .types(
                        "str int float complex bool list dict set tuple bytes bytearray " +
                        "memoryview frozenset object type range self cls " +
                        "print len enumerate zip map filter sum min max abs all any round " +
                        "sorted reversed open input isinstance issubclass getattr setattr " +
                        "hasattr delattr iter next eval exec repr hash id format property " +
                        "staticmethod classmethod super Exception ValueError TypeError KeyError " +
                        "IndexError RuntimeError OSError")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- Java ----
        JAVA = new Builder("Java")
                .extensions(".java")
                .lineComments("//")
                .blockComment("/*", "*/")
                .tripleQuotes()
                .keywords(
                        "abstract assert break case catch class const continue default do else " +
                        "enum extends final finally for goto if implements import instanceof " +
                        "interface native new package private protected public return static " +
                        "strictfp super switch synchronized this throw throws transient try " +
                        "volatile while var record sealed permits non-sealed yield module " +
                        "requires exports opens uses provides to with open transitive")
                .types(
                        "boolean byte char short int long float double void String Object " +
                        "Integer Long Double Float Boolean Character Byte Short List Map Set " +
                        "ArrayList HashMap HashSet Optional Stream Function Consumer Supplier " +
                        "Exception RuntimeException Thread Runnable System Math Collections " +
                        "Arrays Objects StringBuilder StringBuffer Iterable Iterator Collection " +
                        "Queue Deque LinkedList TreeMap TreeSet LocalDate LocalDateTime " +
                        "Duration Instant Path Files File IOException")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- JavaScript / TypeScript ----
        JAVASCRIPT = new Builder("JavaScript")
                .extensions(".js", ".mjs", ".cjs", ".jsx", ".ts", ".tsx")
                .lineComments("//")
                .blockComment("/*", "*/")
                .backtickStrings()
                .keywords(
                        "as async await break case catch class const continue debugger default " +
                        "delete do else export extends finally for from function get if import " +
                        "in instanceof let new of return set static super switch this throw try " +
                        "typeof var void while with yield interface type enum implements " +
                        "namespace declare readonly abstract private protected public keyof " +
                        "infer is asserts unknown never")
                .types(
                        "Array Object String Number Boolean Function Symbol Promise Map Set " +
                        "WeakMap WeakSet Date RegExp Error JSON Math console document window " +
                        "globalThis any bigint undefined NaN Infinity setTimeout clearTimeout " +
                        "setInterval clearInterval fetch Request Response URL Buffer process " +
                        "require module exports")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- C# ----
        CSHARP = new Builder("C#")
                .extensions(".cs")
                .lineComments("//")
                .blockComment("/*", "*/")
                .verbatimAtStrings()
                .tripleQuotes()
                .keywords(
                        "abstract as base break case catch checked class const continue default " +
                        "delegate do else enum event explicit extern finally fixed for foreach " +
                        "goto if implicit in interface internal is lock namespace new operator " +
                        "out override params private protected public readonly ref return sealed " +
                        "sizeof stackalloc static struct switch this throw try typeof unchecked " +
                        "unsafe using virtual volatile while add remove get set init partial " +
                        "record with yield async await when where global from select orderby " +
                        "group by join on equals into let ascending descending")
                .types(
                        "bool byte char decimal double dynamic float int long object sbyte " +
                        "short string uint ulong ushort void var String Object List Dictionary " +
                        "IEnumerable Task Action Func Nullable Exception Console Math Convert " +
                        "DateTime TimeSpan Guid Uri IList ICollection IDictionary ValueTask " +
                        "Stream File Directory Path Encoding")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .build();

        // ---- Rust ----
        RUST = new Builder("Rust")
                .extensions(".rs")
                .lineComments("//")
                .blockComment("/*", "*/")
                .rawRStrings()
                .rustLifetimes()
                .keywords(
                        "as async await break const continue crate dyn else enum extern false " +
                        "fn for if impl in let loop match mod move mut pub ref return self Self " +
                        "static struct super trait true type unsafe use where while yield box " +
                        "macro_rules union")
                .types(
                        "i8 i16 i32 i64 i128 isize u8 u16 u32 u64 u128 usize f32 f64 bool char " +
                        "str String Vec VecDeque Option Result Box Rc Arc RefCell Cell HashMap " +
                        "HashSet BTreeMap BTreeSet LinkedList Cow Path PathBuf OsStr OsString " +
                        "Some None Ok Err")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("#!?\\[[^\\]\\n]*\\]")
                .build();

        // ---- Zig ----
        ZIG = new Builder("Zig")
                .extensions(".zig", ".zon")
                .lineComments("//")
                .blockComment("/*", "*/")
                .zigMultilineStrings()
                .nestedBlockComments()
                .keywords(
                        "addrspace align allowzero and anyframe anytype asm async await break " +
                        "callconv catch comptime const continue defer errdefer enum error " +
                        "export extern false fn for if inline linksection noalias noinline " +
                        "nosuspend null opaque or orelse packed pub resume return struct suspend " +
                        "switch test threadlocal true try union undefined unreachable " +
                        "usingnamespace var volatile while")
                .types(
                        "anyerror anyframe anyopaque anytype bool void noreturn type " +
                        "comptime_int comptime_float " +
                        "isize usize c_char c_short c_ushort c_int c_uint c_long c_ulong " +
                        "c_longlong c_ulonglong c_longdouble f16 f32 f64 f80 f128 " +
                        "i8 i16 i32 i64 i128 u8 u16 u32 u64 u128")
                .capitalizedTypes()
                .number(NUM_ZIG)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- D ----
        D = new Builder("D")
                .extensions(".d", ".di")
                .lineComments("//")
                .blockComment("/*", "*/")
                .blockComment("/+", "+/")
                .backtickStrings()
                .rawRStrings()
                .keywords(
                        "abstract alias align asm assert auto body break case cast catch class " +
                        "const continue debug default delegate delete deprecated do else enum " +
                        "export extern final finally for foreach foreach_reverse function goto " +
                        "if immutable import in inout interface invariant is lazy macro mixin " +
                        "module new nothrow out override package pragma private protected public " +
                        "pure ref return scope shared static struct super switch synchronized " +
                        "template this throw try typeid typeof union unittest version void " +
                        "volatile while with __FILE__ __LINE__")
                .types(
                        "bool byte ubyte short ushort int uint long ulong cent ucent float " +
                        "double real ifloat idouble ireal cfloat cdouble creal char wchar dchar " +
                        "string wstring dstring size_t ptrdiff_t writeln writefln write " +
                        "readln toString length dup idup")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .preprocessor("(?m)^\\s*#\\s*[A-Za-z_]\\w*")
                .build();

        // ---- C / C++ ----
        CPP = new Builder("C/C++")
                .extensions(".c", ".h", ".cpp", ".cc", ".cxx", ".hpp", ".hh", ".hxx",
                        ".ino", ".ipp", ".tpp")
                .lineComments("//")
                .blockComment("/*", "*/")
                .cppRawStrings()
                .keywords(
                        "auto break case const continue default do else enum extern for goto " +
                        "if inline register restrict return sizeof static struct switch typedef " +
                        "union volatile while class namespace template typename public private " +
                        "protected virtual override final friend operator new delete this throw " +
                        "try catch using constexpr decltype nullptr noexcept static_assert " +
                        "consteval constinit concept requires co_await co_return co_yield " +
                        "export import module")
                .types(
                        "void bool char short int long float double signed unsigned wchar_t " +
                        "char8_t char16_t char32_t size_t ptrdiff_t int8_t int16_t int32_t " +
                        "int64_t uint8_t uint16_t uint32_t uint64_t string vector map set " +
                        "unordered_map unordered_set pair")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .preprocessor("(?m)^\\s*#\\s*[A-Za-z_]\\w*")
                .build();

        // ---- Go ----
        GO = new Builder("Go")
                .extensions(".go")
                .lineComments("//")
                .blockComment("/*", "*/")
                .backtickStrings()
                .keywords(
                        "break case chan const continue default defer else fallthrough for func " +
                        "go goto if import interface map package range return select struct " +
                        "switch type var")
                .types(
                        "bool byte complex64 complex128 error float32 float64 int int8 int16 " +
                        "int32 int64 rune string uint uint8 uint16 uint32 uint64 uintptr any " +
                        "append cap close complex copy delete imag len make new panic print " +
                        "println real recover")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .build();

        // ---- Groovy ----
        GROOVY = new Builder("Groovy")
                .extensions(".groovy", ".gvy", ".gy", ".gsh")
                .lineComments("//")
                .blockComment("/*", "*/")
                .tripleQuotes()
                .keywords(
                        "abstract as assert break case catch class const continue def default " +
                        "do else enum extends final finally for goto if implements import in " +
                        "instanceof interface native new package private protected public return " +
                        "static strictfp super switch synchronized this throw throws transient " +
                        "try volatile while trait it")
                .types(
                        "Boolean Byte Character Class Double Float Integer Long Short String " +
                        "Object List Map Set Closure GString Range BigDecimal BigInteger " +
                        "println print sprintf each collect findAll")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- Scala ----
        SCALA = new Builder("Scala")
                .extensions(".scala", ".sc")
                .lineComments("//")
                .blockComment("/*", "*/")
                .tripleQuotes()
                .keywords(
                        "abstract case catch class def do else extends false final finally for " +
                        "forSome if implicit import lazy match new null object override package " +
                        "private protected return sealed super this throw trait try true type " +
                        "val var while with yield given using then enum export extension")
                .types(
                        "Int Long Short Byte Char Float Double Boolean Unit String Any AnyRef " +
                        "AnyVal Nothing Null List Seq Set Map Option Some None Either Left " +
                        "Right Future Vector ArrayBuffer StringBuilder println print readLine")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- Kotlin ----
        KOTLIN = new Builder("Kotlin")
                .extensions(".kt", ".kts")
                .lineComments("//")
                .blockComment("/*", "*/")
                .tripleQuotes()
                .keywords(
                        "as break class continue do else false for fun if in interface is null " +
                        "object package return super this throw true try typealias typeof val " +
                        "var when while by catch constructor delegate dynamic field file " +
                        "finally get import init param property receiver set setparam where " +
                        "actual abstract annotation companion const crossinline data enum expect " +
                        "external final infix inline inner internal lateinit noinline open " +
                        "operator out override private protected public reified sealed suspend " +
                        "tailrec vararg it")
                .types(
                        "Any Unit Nothing String Int Long Short Byte Char Float Double Boolean " +
                        "List MutableList Set MutableSet Map MutableMap Array IntArray LongArray " +
                        "BooleanArray println print readLine require check error lazy")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- Lua ----
        LUA = new Builder("Lua")
                .extensions(".lua")
                .lineComments("--")
                .blockComment("--[[", "]]")
                .luaLongStrings()
                .keywords(
                        "and break do else elseif end false for function goto if in local nil " +
                        "not or repeat return then true until while")
                .types(
                        "nil boolean number string table function thread userdata self " +
                        "assert collectgarbage dofile error getmetatable ipairs load loadfile " +
                        "next pairs pcall print rawequal rawget rawlen rawset require select " +
                        "setmetatable tonumber tostring type xpcall")
                .number(NUM_COMMON)
                .build();

        // ---- Basic ----
        BASIC = new Builder("Basic")
                .extensions(".bas", ".bi", ".bb", ".vb")
                .lineComments("'")
                .remComments()
                .singleQuoteStrings(false)
                .doubledQuoteEscape()
                .caseInsensitive()
                .keywords(
                        "let dim if then else elseif end for to step next while wend do loop " +
                        "until select case is print input open close read write goto gosub " +
                        "return sub function call rem and or not xor eqv imp mod as integer " +
                        "string long double single currency boolean byte date")
                .types(
                        "integer long single double string boolean byte currency date variant " +
                        "object")
                .number(NUM_BASIC)
                .build();

        // ---- VBScript / VBA ----
        VBS = new Builder("VBS")
                .extensions(".vbs", ".vba", ".cls", ".frm")
                .lineComments("'")
                .remComments()
                .singleQuoteStrings(false)
                .doubledQuoteEscape()
                .caseInsensitive()
                .keywords(
                        "dim redim if then else elseif end for each in next to step while wend " +
                        "do loop until select case is sub function class property get let set " +
                        "public private const call byref byval rem and or not xor eqv imp mod new " +
                        "nothing true false empty null")
                .types(
                        "integer long single double string boolean byte currency date variant " +
                        "object")
                .number(NUM_BASIC)
                .build();

        // ---- GDScript ----
        GDSCRIPT = new Builder("GDScript")
                .extensions(".gd")
                .lineComments("#")
                .tripleQuotes()
                .keywords(
                        "and as assert await break class class_name const continue elif else " +
                        "enum extends false for func if in is match not null or pass preload " +
                        "return self signal static super true var void while yield")
                .types(
                        "bool int float String Vector2 Vector2i Vector3 Vector3i Vector4 Rect2 " +
                        "Rect2i Transform2D Transform3D Basis Quaternion Color NodePath RID " +
                        "Array Dictionary Callable Signal PackedByteArray PackedInt32Array " +
                        "PackedInt64Array PackedFloat32Array PackedFloat64Array " +
                        "PackedStringArray PackedVector2Array PackedVector3Array PackedColorArray")
                .capitalizedTypes()
                .number(NUM_COMMON)
                .annotation("@[A-Za-z_]\\w*")
                .build();

        // ---- Assembler (x86 / x86-64 / NASM / GAS) ----
        ASSEMBLER = new Builder("Assembler")
                .extensions(".asm", ".s", ".nasm", ".a51")
                .lineComments(";", "#", "//")
                .blockComment("/*", "*/")
                .caseInsensitive()
                .keywords(
                        "mov movabs movzx movsx movsxd lea push pop pushf popf add adc sub sbb " +
                        "mul imul div idiv inc dec neg cmp test and or xor not shl shr sal sar " +
                        "rol ror rcl rcr bt bts btr btc bsf bsr popcnt lzcnt tzcnt " +
                        "jmp je jne jz jnz jg jge jl jle ja jae jb jbe jc jnc jo jno js jns jp jnp " +
                        "call ret retn leave enter nop int into iret iretd syscall sysenter hlt " +
                        "cpuid rdtsc rdtscp xchg xadd cmpxchg cmpxchg8b cmpxchg16b bswap " +
                        "stosb stosw stosd stosq movsb movsw movsd movsq lodsb lodsw lodsd lodsq " +
                        "scasb scasw scasd scasq cmpsb cmpsw cmpsd cmpsq rep repe repz repne repnz " +
                        "loop loope loopz loopne loopnz clc stc cmc cli sti cld std " +
                        "fld fst fstp fadd fsub fmul fdiv " +
                        "vaddps vaddpd vsubps vsubpd vmulps vmulpd vdivps vdivpd " +
                        "vmovaps vmovapd vmovups vmovupd vmovdqa vmovdqu vpxor vpand vpor " +
                        "section segment global globl extern public db dw dd dq dt equ set align " +
                        "p2align balign bits org times byte word dword qword ptr offset " +
                        "resb resw resd resq rest incbin")
                .types(
                        "rax rbx rcx rdx rsi rdi rbp rsp rip r8 r9 r10 r11 r12 r13 r14 r15 " +
                        "eax ebx ecx edx esi edi ebp esp eip ax bx cx dx si di bp sp ip " +
                        "al ah bl bh cl ch dl dh sil dil spl bpl r8b r9b r10b r11b r12b r13b " +
                        "r14b r15b r8w r9w r10w r11w r12w r13w r14w r15w " +
                        "r8d r9d r10d r11d r12d r13d r14d r15d " +
                        "cs ds es fs gs ss cr0 cr2 cr3 cr4 dr0 dr1 dr2 dr3 dr6 dr7 " +
                        "rflags eflags flags xmm0 xmm1 xmm2 xmm3 xmm4 xmm5 xmm6 xmm7 " +
                        "xmm8 xmm9 xmm10 xmm11 xmm12 xmm13 xmm14 xmm15 " +
                        "ymm0 ymm1 ymm2 ymm3 ymm4 ymm5 ymm6 ymm7 " +
                        "ymm8 ymm9 ymm10 ymm11 ymm12 ymm13 ymm14 ymm15 " +
                        "zmm0 zmm1 zmm2 zmm3 zmm4 zmm5 zmm6 zmm7 k0 k1 k2 k3 k4 k5 k6 k7")
                .label("(?m)^[ \\t]*([A-Za-z_.$][A-Za-z0-9_.$]*)[ \\t]*:")
                .directive("(?m)(?:^[ \\t]*|(?<=\\s))(\\.?(?:text|data|bss|rodata|section|" +
                        "segment|globl|global|extern|public|type|size|align|p2align|balign|" +
                        "byte|word|long|int|quad|octa|ascii|asciz|string|zero|space|org|equ|" +
                        "set|macro|endm|include|incbin|intel_syntax|att_syntax|db|dw|dd|dq|" +
                        "dt|resb|resw|resd|resq|rest|times|bits|default|%define|%include|" +
                        "%macro|%endmacro|%assign))\\b")
                .number(NUM_ASSEMBLER)
                .build();

        // ---- Pascal ----
        PASCAL = new Builder("Pascal")
                .extensions(".pas", ".pp", ".p", ".dpr", ".dpk", ".lpr")
                .lineComments("//")
                .blockComment("{", "}")
                .blockComment("(*", "*)")
                .doubleQuoteStrings(false)
                .doubledQuoteEscape()
                .noBackslashEscape()
                .caseInsensitive()
                .keywords(
                        "and array begin case const div do downto else end file for function " +
                        "goto if in label mod nil not of or packed procedure program record " +
                        "repeat set then to type until uses var while with class object " +
                        "interface implementation unit library")
                .types(
                        "integer longint shortint int64 qword byte word cardinal boolean char " +
                        "string ansistring widestring real single double extended currency " +
                        "variant pointer")
                .capitalizedTypes()
                .number(NUM_PASCAL)
                .build();

        register(PLAIN, PYTHON, JAVA, JAVASCRIPT, CSHARP, RUST, ZIG, D, CPP, GO,
                GROOVY, SCALA, KOTLIN, LUA, BASIC, VBS, GDSCRIPT, ASSEMBLER, PASCAL);

        // Частые функции, методы и макросы, которых нет среди типов языка.
        // Они нужны только для автодополнения и не меняют подсветку.
        addCompletionWords(PLAIN,
                "println printf readLine read write close open main arg args value values");
        addCompletionWords(PYTHON,
                "println printf main argv kwargs args");
        addCompletionWords(JAVA,
                "println printf main args toString equals hashCode get set add remove size " +
                "stream collect forEach map filter");
        addCompletionWords(JAVASCRIPT,
                "log warn error querySelector getElementById addEventListener " +
                "removeEventListener createElement appendChild");
        addCompletionWords(CSHARP,
                "WriteLine Write ReadLine Read ToString Equals GetHashCode Add Remove Count");
        addCompletionWords(RUST,
                "println print format vec panic assert assert_eq dbg todo unimplemented " +
                "write writeln");
        addCompletionWords(ZIG,
                "@import @intCast @floatCast @ptrCast @alignCast @as @sizeOf @TypeOf " +
                "@compileError @panic @memcpy @memset @min @max std debug print allocator");
        addCompletionWords(D,
                "writeln writefln write readln toString length dup idup");
        addCompletionWords(CPP,
                "printf scanf malloc calloc realloc free memcpy memset strlen strcmp " +
                "cout cin endl vector string");
        addCompletionWords(GO,
                "fmt Println Printf Sprintf Errorf len append make new cap copy delete");
        addCompletionWords(GROOVY,
                "println print sprintf each collect findAll");
        addCompletionWords(SCALA,
                "println print readLine");
        addCompletionWords(KOTLIN,
                "println print readLine require check error lazy");
        addCompletionWords(LUA,
                "print io os math table string pairs ipairs require");
        addCompletionWords(BASIC,
                "print input open close read write");
        addCompletionWords(VBS,
                "MsgBox WScript CreateObject Len Trim CStr CInt IsEmpty Nothing");
        addCompletionWords(GDSCRIPT,
                "print printerr push_error get_node connect emit_signal instantiate " +
                "queue_free _ready _process");
        addCompletionWords(PASCAL,
                "writeln write readln read Length SetLength Inc Dec Ord Chr StrToInt " +
                "IntToStr Format");
    }

    private static void register(Language... languages) {
        for (Language language : languages) ALL.add(language);
    }

    private static void addCompletionWords(Language language, String text) {
        Set<String> words = new LinkedHashSet<>(language.completionExtras);
        words.addAll(Language.words(text));
        language.completionExtras = Set.copyOf(words);
    }

    // ===================== ОПРЕДЕЛЕНИЕ ЯЗЫКА =====================

    /** Определяет язык по имени файла (по расширению). */
    static Language fromFileName(String fileName) {
        if (fileName == null) return PLAIN;
        String lower = fileName.toLowerCase(Locale.ROOT);
        for (Language language : ALL) {
            for (String extension : language.extensions) {
                if (lower.endsWith(extension)) return language;
            }
        }
        return PLAIN;
    }

    /** Возвращает язык по расширению пути или {@link #PLAIN}. */
    static Language fromPath(java.nio.file.Path path) {
        if (path == null || path.getFileName() == null) return PLAIN;
        return fromFileName(path.getFileName().toString());
    }

    /** Все языки в том порядке, в котором они показываются в списке. */
    static List<Language> all() {
        return List.copyOf(ALL);
    }

    private static final Pattern ASM_INSTRUCTION = Pattern.compile(
            "(?i)^\\s*(?:[A-Za-z_.$][A-Za-z0-9_.$]*\\s*:\\s*)?"
            + "(?:mov|movzx|movsx|movsxd|lea|push|pop|add|adc|sub|sbb|mul|imul|div|idiv|"
            + "inc|dec|neg|cmp|test|and|or|xor|not|shl|shr|sal|sar|rol|ror|jmp|je|jne|jz|"
            + "jnz|jg|jge|jl|jle|ja|jae|jb|jbe|call|ret|leave|enter|nop|int|syscall|sysenter|"
            + "hlt|cpuid|rdtsc|xchg|cmpxchg|bswap|stosb|stosw|stosd|stosq|movsb|movsw|movsd|"
            + "movsq|lodsb|lodsw|lodsd|lodsq|scasb|scasw|scasd|scasq|cmpsb|cmpsw|cmpsd|cmpsq|"
            + "rep|repe|repne|loop|loope|loopne|fld|fst|fstp|fadd|fsub|fmul|fdiv|"
            + "vaddps|vaddpd|vsubps|vsubpd|vmulps|vmulpd|vdivps|vdivpd|vmovaps|vmovups|"
            + "vmovdqa|vmovdqu|vpxor|vpand|vpor)\\b");

    private static final Pattern ASM_REGISTER = Pattern.compile(
            "(?i)\\b(?:rax|rbx|rcx|rdx|rsi|rdi|rbp|rsp|rip|r8|r9|r10|r11|r12|r13|r14|r15|"
            + "eax|ebx|ecx|edx|esi|edi|ebp|esp|eip|ax|bx|cx|dx|si|di|bp|sp|ip|al|ah|bl|bh|"
            + "cl|ch|dl|dh|xmm\\d+|ymm\\d+|zmm\\d+|k[0-7])\\b");

    private static final Pattern ASM_DIRECTIVE = Pattern.compile(
            "(?im)^\\s*(?:\\.?(?:text|data|bss|rodata|section|segment|globl|global|extern|"
            + "public|type|size|align|p2align|balign|bits|org|db|dw|dd|dq|dt|equ|times)|"
            + "%define|%include|%macro|%endmacro|%assign)\\b");

    private static final Pattern ZIG_MARKER = Pattern.compile(
            "(?:(?:^|[^A-Za-z0-9_])(?:pub\\s+)?fn\\s+[A-Za-z_]\\w*\\s*\\(" +
            "|(?:^|[^A-Za-z0-9_])@import\\s*\\(" +
            "|\\b(?:comptime|errdefer|orelse|unreachable|usingnamespace)\\b)");

    /**
     * Небольшое эвристическое определение языка для безымянной вкладки.
     * Например, {@code mov rax, rax} или {@code pub fn main() void} начинают
     * подсвечиваться сразу, без сохранения файла с нужным расширением.
     */
    static Language detectByContent(String text) {
        if (text == null || text.isBlank()) return PLAIN;
        String[] lines = text.split("\\R", -1);
        int asmConfidence = 0;
        int zigConfidence = 0;
        int examined = 0;
        for (String line : lines) {
            if (examined++ >= 200) break;
            if (line.isBlank()) continue;

            if (ASM_DIRECTIVE.matcher(line).find()) {
                asmConfidence += 2;
                continue;
            }
            if (ASM_INSTRUCTION.matcher(line).find()
                    && ASM_REGISTER.matcher(line).find()) {
                asmConfidence += 2;
                if (asmConfidence >= 2) return ASSEMBLER;
            }

            if (ZIG_MARKER.matcher(line).find()) {
                zigConfidence += 2;
                if (zigConfidence >= 2) return ZIG;
            }
        }
        if (asmConfidence >= 2) return ASSEMBLER;
        return zigConfidence >= 2 ? ZIG : PLAIN;
    }

    // ===================== СКОМПИЛИРОВАННЫЕ ШАБЛОНЫ =====================

    Pattern functionsPattern() {
        if (functionsPattern == null) {
            functionsPattern = Pattern.compile("\\b([A-Za-z_][A-Za-z0-9_]*)[ \\t]*\\(");
        }
        return functionsPattern;
    }

    Pattern keywordsPattern() {
        if (keywordsPattern == null) {
            keywordsPattern = compileWords(keywords);
        }
        return keywordsPattern;
    }

    Pattern typesPattern() {
        if (typesPattern == null) {
            typesPattern = compileWords(types);
        }
        return typesPattern;
    }

    Pattern numbersPattern() {
        if (numbersPattern == null) {
            numbersPattern = Pattern.compile(numberRegex);
        }
        return numbersPattern;
    }

    Pattern labelPattern() {
        if (labelRegex == null) return null;
        if (labelPattern == null) {
            labelPattern = compileSpecial(labelRegex);
        }
        return labelPattern;
    }

    Pattern directivePattern() {
        if (directiveRegex == null) return null;
        if (directivePattern == null) {
            directivePattern = compileSpecial(directiveRegex);
        }
        return directivePattern;
    }

    private Pattern compileSpecial(String regex) {
        int flags = Pattern.MULTILINE;
        if (caseInsensitive) flags |= Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE;
        return Pattern.compile(regex, flags);
    }

    private Pattern compileWords(Set<String> words) {
        if (words.isEmpty()) return Pattern.compile("(?!)"); // никогда не совпадает
        StringBuilder regex = new StringBuilder("\\b(?:");
        boolean first = true;
        for (String word : words) {
            if (!first) regex.append('|');
            regex.append(Pattern.quote(word));
            first = false;
        }
        regex.append(")\\b");
        int flags = caseInsensitive ? Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE : 0;
        return Pattern.compile(regex.toString(), flags);
    }

    /** Является ли слово ключевым для этого языка. */
    boolean isKeyword(String word) {
        if (word == null) return false;
        return keywords.contains(caseInsensitive ? word.toLowerCase(Locale.ROOT) : word);
    }

    /**
     * Слова языка для автодополнения: ключевые слова, типы и встроенные
     * функции. Для каждого языка набор строится из уже существующих правил
     * подсветки, поэтому подсказки доступны везде, где доступна подсветка.
     */
    Set<String> completionWords() {
        if (completionWords == null) {
            Set<String> words = new LinkedHashSet<>(keywords);
            words.addAll(types);
            words.addAll(completionExtras);
            completionWords = Set.copyOf(words);
        }
        return completionWords;
    }

    // ===================== BUILDER =====================

    private static Set<String> words(String text) {
        Set<String> result = new LinkedHashSet<>();
        for (String word : text.trim().split("\\s+")) {
            if (!word.isEmpty()) result.add(word);
        }
        return result;
    }

    private static final class Builder {
        final String displayName;
        final List<String> extensions = new ArrayList<>();
        final List<String> lineComments = new ArrayList<>();
        final List<String[]> blockComments = new ArrayList<>();
        Set<String> keywords = Set.of();
        Set<String> types = Set.of();
        boolean doubleQuoteStrings = true;
        boolean singleQuoteStrings = true;
        boolean backtickStrings;
        boolean tripleQuotes;
        boolean rustLifetimes;
        boolean verbatimAtStrings;
        boolean rawRStrings;
        boolean luaLongStrings;
        boolean cppRawStrings;
        boolean doubledQuoteEscape;
        boolean backslashEscape = true;
        boolean remComments;
        boolean caseInsensitive;
        boolean capitalizedTypes;
        boolean zigMultilineStrings;
        boolean nestedBlockComments;
        String numberRegex = NUM_COMMON;
        String preprocessorRegex;
        String annotationRegex;
        String labelRegex;
        String directiveRegex;

        Builder(String displayName) {
            this.displayName = displayName;
        }

        Builder extensions(String... values) {
            for (String value : values) extensions.add(value);
            return this;
        }

        Builder lineComments(String... values) {
            for (String value : values) lineComments.add(value);
            return this;
        }

        Builder blockComment(String start, String end) {
            blockComments.add(new String[]{start, end});
            return this;
        }

        Builder keywords(String value) {
            keywords = words(value);
            return this;
        }

        Builder types(String value) {
            types = words(value);
            return this;
        }

        Builder doubleQuoteStrings(boolean value) {
            doubleQuoteStrings = value;
            return this;
        }

        Builder singleQuoteStrings(boolean value) {
            singleQuoteStrings = value;
            return this;
        }

        Builder backtickStrings() {
            backtickStrings = true;
            return this;
        }

        Builder tripleQuotes() {
            tripleQuotes = true;
            return this;
        }

        Builder rustLifetimes() {
            rustLifetimes = true;
            return this;
        }

        Builder verbatimAtStrings() {
            verbatimAtStrings = true;
            return this;
        }

        Builder rawRStrings() {
            rawRStrings = true;
            return this;
        }

        Builder luaLongStrings() {
            luaLongStrings = true;
            return this;
        }

        Builder cppRawStrings() {
            cppRawStrings = true;
            return this;
        }

        Builder doubledQuoteEscape() {
            doubledQuoteEscape = true;
            return this;
        }

        Builder noBackslashEscape() {
            backslashEscape = false;
            return this;
        }

        Builder remComments() {
            remComments = true;
            return this;
        }

        Builder caseInsensitive() {
            caseInsensitive = true;
            return this;
        }

        Builder capitalizedTypes() {
            capitalizedTypes = true;
            return this;
        }

        Builder zigMultilineStrings() {
            zigMultilineStrings = true;
            return this;
        }

        Builder nestedBlockComments() {
            nestedBlockComments = true;
            return this;
        }

        Builder number(String regex) {
            numberRegex = regex;
            return this;
        }

        Builder preprocessor(String regex) {
            preprocessorRegex = regex;
            return this;
        }

        Builder annotation(String regex) {
            annotationRegex = regex;
            return this;
        }

        Builder label(String regex) {
            labelRegex = regex;
            return this;
        }

        Builder directive(String regex) {
            directiveRegex = regex;
            return this;
        }

        Language build() {
            return new Language(this);
        }
    }
}
