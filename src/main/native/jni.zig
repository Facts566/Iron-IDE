// Generated from JDK 21 jni.h via `zig translate-c`. Do not edit by hand.
const __root = @This();
pub const __builtin = @import("std").zig.c_translation.builtins;
pub const __helpers = @import("std").zig.c_translation.helpers;
pub const ptrdiff_t = c_long;
pub const wchar_t = c_int;
pub const max_align_t = extern struct {
    __aro_max_align_ll: c_longlong = 0,
    __aro_max_align_ld: c_longdouble = 0,
};
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint = 0,
    unnamed_1: c_uint = 0,
    unnamed_2: ?*anyopaque = null,
    unnamed_3: ?*anyopaque = null,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
pub const va_list = __builtin_va_list;
pub const __gnuc_va_list = __builtin_va_list;
pub const __u_char = u8;
pub const __u_short = c_ushort;
pub const __u_int = c_uint;
pub const __u_long = c_ulong;
pub const __int8_t = i8;
pub const __uint8_t = u8;
pub const __int16_t = c_short;
pub const __uint16_t = c_ushort;
pub const __int32_t = c_int;
pub const __uint32_t = c_uint;
pub const __int64_t = c_long;
pub const __uint64_t = c_ulong;
pub const __int_least8_t = __int8_t;
pub const __uint_least8_t = __uint8_t;
pub const __int_least16_t = __int16_t;
pub const __uint_least16_t = __uint16_t;
pub const __int_least32_t = __int32_t;
pub const __uint_least32_t = __uint32_t;
pub const __int_least64_t = __int64_t;
pub const __uint_least64_t = __uint64_t;
pub const __quad_t = c_long;
pub const __u_quad_t = c_ulong;
pub const __intmax_t = c_long;
pub const __uintmax_t = c_ulong;
pub const __dev_t = c_ulong;
pub const __uid_t = c_uint;
pub const __gid_t = c_uint;
pub const __ino_t = c_ulong;
pub const __ino64_t = c_ulong;
pub const __mode_t = c_uint;
pub const __nlink_t = c_ulong;
pub const __off_t = c_long;
pub const __off64_t = c_long;
pub const __pid_t = c_int;
pub const __fsid_t = extern struct {
    __val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __clock_t = c_long;
pub const __rlim_t = c_ulong;
pub const __rlim64_t = c_ulong;
pub const __id_t = c_uint;
pub const __time_t = c_long;
pub const __useconds_t = c_uint;
pub const __suseconds_t = c_long;
pub const __suseconds64_t = c_long;
pub const __daddr_t = c_int;
pub const __key_t = c_int;
pub const __clockid_t = c_int;
pub const __timer_t = ?*anyopaque;
pub const __blksize_t = c_long;
pub const __blkcnt_t = c_long;
pub const __blkcnt64_t = c_long;
pub const __fsblkcnt_t = c_ulong;
pub const __fsblkcnt64_t = c_ulong;
pub const __fsfilcnt_t = c_ulong;
pub const __fsfilcnt64_t = c_ulong;
pub const __fsword_t = c_long;
pub const __ssize_t = c_long;
pub const __syscall_slong_t = c_long;
pub const __syscall_ulong_t = c_ulong;
pub const __loff_t = __off64_t;
pub const __caddr_t = [*c]u8;
pub const __intptr_t = c_long;
pub const __socklen_t = c_uint;
pub const __sig_atomic_t = c_int;
const union_unnamed_2 = extern union {
    __wch: c_uint,
    __wchb: [4]u8,
};
pub const __mbstate_t = extern struct {
    __count: c_int = 0,
    __value: union_unnamed_2 = @import("std").mem.zeroes(union_unnamed_2),
};
pub const struct__G_fpos_t = extern struct {
    __pos: __off_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos_t = struct__G_fpos_t;
pub const struct__G_fpos64_t = extern struct {
    __pos: __off64_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos64_t = struct__G_fpos64_t;
pub const struct__IO_marker = opaque {};
pub const _IO_lock_t = anyopaque;
pub const struct__IO_codecvt = opaque {};
pub const struct__IO_wide_data = opaque {};
pub const struct__IO_FILE = extern struct {
    _flags: c_int = 0,
    _IO_read_ptr: [*c]u8 = null,
    _IO_read_end: [*c]u8 = null,
    _IO_read_base: [*c]u8 = null,
    _IO_write_base: [*c]u8 = null,
    _IO_write_ptr: [*c]u8 = null,
    _IO_write_end: [*c]u8 = null,
    _IO_buf_base: [*c]u8 = null,
    _IO_buf_end: [*c]u8 = null,
    _IO_save_base: [*c]u8 = null,
    _IO_backup_base: [*c]u8 = null,
    _IO_save_end: [*c]u8 = null,
    _markers: ?*struct__IO_marker = null,
    _chain: [*c]struct__IO_FILE = null,
    _fileno: c_int = 0,
    _flags2: c_int = 0,
    _old_offset: __off_t = 0,
    _cur_column: c_ushort = 0,
    _vtable_offset: i8 = 0,
    _shortbuf: [1]u8 = @import("std").mem.zeroes([1]u8),
    _lock: ?*_IO_lock_t = null,
    _offset: __off64_t = 0,
    _codecvt: ?*struct__IO_codecvt = null,
    _wide_data: ?*struct__IO_wide_data = null,
    _freeres_list: [*c]struct__IO_FILE = null,
    _freeres_buf: ?*anyopaque = null,
    __pad5: usize = 0,
    _mode: c_int = 0,
    _unused2: [20]u8 = @import("std").mem.zeroes([20]u8),
    pub const fclose = __root.fclose;
    pub const fflush = __root.fflush;
    pub const fflush_unlocked = __root.fflush_unlocked;
    pub const setbuf = __root.setbuf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuffer = __root.setbuffer;
    pub const setlinebuf = __root.setlinebuf;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const fgetc_unlocked = __root.fgetc_unlocked;
    pub const getw = __root.getw;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const clearerr = __root.clearerr;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const clearerr_unlocked = __root.clearerr_unlocked;
    pub const feof_unlocked = __root.feof_unlocked;
    pub const ferror_unlocked = __root.ferror_unlocked;
    pub const fileno = __root.fileno;
    pub const fileno_unlocked = __root.fileno_unlocked;
    pub const pclose = __root.pclose;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const __uflow = __root.__uflow;
    pub const __overflow = __root.__overflow;
    pub const unlocked = __root.fflush_unlocked;
    pub const uflow = __root.__uflow;
    pub const overflow = __root.__overflow;
};
pub const __FILE = struct__IO_FILE;
pub const FILE = struct__IO_FILE;
pub const cookie_read_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_write_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]const u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_seek_function_t = fn (__cookie: ?*anyopaque, __pos: [*c]__off64_t, __w: c_int) callconv(.c) c_int;
pub const cookie_close_function_t = fn (__cookie: ?*anyopaque) callconv(.c) c_int;
pub const struct__IO_cookie_io_functions_t = extern struct {
    read: ?*const cookie_read_function_t = null,
    write: ?*const cookie_write_function_t = null,
    seek: ?*const cookie_seek_function_t = null,
    close: ?*const cookie_close_function_t = null,
};
pub const cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const off_t = __off_t;
pub const fpos_t = __fpos_t;
pub extern var stdin: [*c]FILE;
pub extern var stdout: [*c]FILE;
pub extern var stderr: [*c]FILE;
pub extern fn remove(__filename: [*c]const u8) c_int;
pub extern fn rename(__old: [*c]const u8, __new: [*c]const u8) c_int;
pub extern fn renameat(__oldfd: c_int, __old: [*c]const u8, __newfd: c_int, __new: [*c]const u8) c_int;
pub extern fn fclose(__stream: [*c]FILE) c_int;
pub extern fn tmpfile() [*c]FILE;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpnam_r(__s: [*c]u8) [*c]u8;
pub extern fn tempnam(__dir: [*c]const u8, __pfx: [*c]const u8) [*c]u8;
pub extern fn fflush(__stream: [*c]FILE) c_int;
pub extern fn fflush_unlocked(__stream: [*c]FILE) c_int;
pub extern fn fopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8) [*c]FILE;
pub extern fn freopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8, noalias __stream: [*c]FILE) [*c]FILE;
pub extern fn fdopen(__fd: c_int, __modes: [*c]const u8) [*c]FILE;
pub extern fn fopencookie(noalias __magic_cookie: ?*anyopaque, noalias __modes: [*c]const u8, __io_funcs: cookie_io_functions_t) [*c]FILE;
pub extern fn fmemopen(__s: ?*anyopaque, __len: usize, __modes: [*c]const u8) [*c]FILE;
pub extern fn open_memstream(__bufloc: [*c][*c]u8, __sizeloc: [*c]usize) [*c]FILE;
pub extern fn setbuf(noalias __stream: [*c]FILE, noalias __buf: [*c]u8) void;
pub extern fn setvbuf(noalias __stream: [*c]FILE, noalias __buf: [*c]u8, __modes: c_int, __n: usize) c_int;
pub extern fn setbuffer(noalias __stream: [*c]FILE, noalias __buf: [*c]u8, __size: usize) void;
pub extern fn setlinebuf(__stream: [*c]FILE) void;
pub extern fn fprintf(noalias __stream: [*c]FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn printf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfprintf(noalias __s: [*c]FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vprintf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn snprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vsnprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vasprintf(noalias __ptr: [*c][*c]u8, noalias __f: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn __asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn vdprintf(__fd: c_int, noalias __fmt: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn dprintf(__fd: c_int, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias __stream: [*c]FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn scanf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(noalias __s: [*c]FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vscanf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_1) c_int;
pub extern fn fgetc(__stream: [*c]FILE) c_int;
pub extern fn getc(__stream: [*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn getc_unlocked(__stream: [*c]FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn fgetc_unlocked(__stream: [*c]FILE) c_int;
pub extern fn fputc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putchar(__c: c_int) c_int;
pub extern fn fputc_unlocked(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putc_unlocked(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn putchar_unlocked(__c: c_int) c_int;
pub extern fn getw(__stream: [*c]FILE) c_int;
pub extern fn putw(__w: c_int, __stream: [*c]FILE) c_int;
pub extern fn fgets(noalias __s: [*c]u8, __n: c_int, noalias __stream: [*c]FILE) [*c]u8;
pub extern fn __getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn getline(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, noalias __stream: [*c]FILE) __ssize_t;
pub extern fn fputs(noalias __s: [*c]const u8, noalias __stream: [*c]FILE) c_int;
pub extern fn puts(__s: [*c]const u8) c_int;
pub extern fn ungetc(__c: c_int, __stream: [*c]FILE) c_int;
pub extern fn fread(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fwrite(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __s: [*c]FILE) usize;
pub extern fn fread_unlocked(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fwrite_unlocked(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __stream: [*c]FILE) usize;
pub extern fn fseek(__stream: [*c]FILE, __off: c_long, __whence: c_int) c_int;
pub extern fn ftell(__stream: [*c]FILE) c_long;
pub extern fn rewind(__stream: [*c]FILE) void;
pub extern fn fseeko(__stream: [*c]FILE, __off: __off_t, __whence: c_int) c_int;
pub extern fn ftello(__stream: [*c]FILE) __off_t;
pub extern fn fgetpos(noalias __stream: [*c]FILE, noalias __pos: [*c]fpos_t) c_int;
pub extern fn fsetpos(__stream: [*c]FILE, __pos: [*c]const fpos_t) c_int;
pub extern fn clearerr(__stream: [*c]FILE) void;
pub extern fn feof(__stream: [*c]FILE) c_int;
pub extern fn ferror(__stream: [*c]FILE) c_int;
pub extern fn clearerr_unlocked(__stream: [*c]FILE) void;
pub extern fn feof_unlocked(__stream: [*c]FILE) c_int;
pub extern fn ferror_unlocked(__stream: [*c]FILE) c_int;
pub extern fn perror(__s: [*c]const u8) void;
pub extern fn fileno(__stream: [*c]FILE) c_int;
pub extern fn fileno_unlocked(__stream: [*c]FILE) c_int;
pub extern fn pclose(__stream: [*c]FILE) c_int;
pub extern fn popen(__command: [*c]const u8, __modes: [*c]const u8) [*c]FILE;
pub extern fn ctermid(__s: [*c]u8) [*c]u8;
pub extern fn flockfile(__stream: [*c]FILE) void;
pub extern fn ftrylockfile(__stream: [*c]FILE) c_int;
pub extern fn funlockfile(__stream: [*c]FILE) void;
pub extern fn __uflow([*c]FILE) c_int;
pub extern fn __overflow([*c]FILE, c_int) c_int;
pub const jint = c_int;
pub const jlong = c_long;
pub const jbyte = i8;
pub const jboolean = u8;
pub const jchar = c_ushort;
pub const jshort = c_short;
pub const jfloat = f32;
pub const jdouble = f64;
pub const jsize = jint;
pub const struct__jobject = opaque {};
pub const jobject = ?*struct__jobject;
pub const jclass = jobject;
pub const jthrowable = jobject;
pub const jstring = jobject;
pub const jarray = jobject;
pub const jbooleanArray = jarray;
pub const jbyteArray = jarray;
pub const jcharArray = jarray;
pub const jshortArray = jarray;
pub const jintArray = jarray;
pub const jlongArray = jarray;
pub const jfloatArray = jarray;
pub const jdoubleArray = jarray;
pub const jobjectArray = jarray;
pub const jweak = jobject;
pub const union_jvalue = extern union {
    z: jboolean,
    b: jbyte,
    c: jchar,
    s: jshort,
    i: jint,
    j: jlong,
    f: jfloat,
    d: jdouble,
    l: jobject,
};
pub const jvalue = union_jvalue;
pub const struct__jfieldID = opaque {};
pub const jfieldID = ?*struct__jfieldID;
pub const struct__jmethodID = opaque {};
pub const jmethodID = ?*struct__jmethodID;
pub const JNIInvalidRefType: c_int = 0;
pub const JNILocalRefType: c_int = 1;
pub const JNIGlobalRefType: c_int = 2;
pub const JNIWeakGlobalRefType: c_int = 3;
pub const enum__jobjectType = c_uint;
pub const jobjectRefType = enum__jobjectType;
pub const JNINativeMethod = extern struct {
    name: [*c]u8 = null,
    signature: [*c]u8 = null,
    fnPtr: ?*anyopaque = null,
};
pub const JNIEnv = [*c]const struct_JNINativeInterface_;
pub const struct_JNIInvokeInterface_ = extern struct {
    reserved0: ?*anyopaque = null,
    reserved1: ?*anyopaque = null,
    reserved2: ?*anyopaque = null,
    DestroyJavaVM: ?*const fn (vm: [*c]JavaVM) callconv(.c) jint = null,
    AttachCurrentThread: ?*const fn (vm: [*c]JavaVM, penv: [*c]?*anyopaque, args: ?*anyopaque) callconv(.c) jint = null,
    DetachCurrentThread: ?*const fn (vm: [*c]JavaVM) callconv(.c) jint = null,
    GetEnv: ?*const fn (vm: [*c]JavaVM, penv: [*c]?*anyopaque, version: jint) callconv(.c) jint = null,
    AttachCurrentThreadAsDaemon: ?*const fn (vm: [*c]JavaVM, penv: [*c]?*anyopaque, args: ?*anyopaque) callconv(.c) jint = null,
};
pub const JavaVM = [*c]const struct_JNIInvokeInterface_;
pub const struct_JNINativeInterface_ = extern struct {
    reserved0: ?*anyopaque = null,
    reserved1: ?*anyopaque = null,
    reserved2: ?*anyopaque = null,
    reserved3: ?*anyopaque = null,
    GetVersion: ?*const fn (env: [*c]JNIEnv) callconv(.c) jint = null,
    DefineClass: ?*const fn (env: [*c]JNIEnv, name: [*c]const u8, loader: jobject, buf: [*c]const jbyte, len: jsize) callconv(.c) jclass = null,
    FindClass: ?*const fn (env: [*c]JNIEnv, name: [*c]const u8) callconv(.c) jclass = null,
    FromReflectedMethod: ?*const fn (env: [*c]JNIEnv, method: jobject) callconv(.c) jmethodID = null,
    FromReflectedField: ?*const fn (env: [*c]JNIEnv, field: jobject) callconv(.c) jfieldID = null,
    ToReflectedMethod: ?*const fn (env: [*c]JNIEnv, cls: jclass, methodID: jmethodID, isStatic: jboolean) callconv(.c) jobject = null,
    GetSuperclass: ?*const fn (env: [*c]JNIEnv, sub: jclass) callconv(.c) jclass = null,
    IsAssignableFrom: ?*const fn (env: [*c]JNIEnv, sub: jclass, sup: jclass) callconv(.c) jboolean = null,
    ToReflectedField: ?*const fn (env: [*c]JNIEnv, cls: jclass, fieldID: jfieldID, isStatic: jboolean) callconv(.c) jobject = null,
    Throw: ?*const fn (env: [*c]JNIEnv, obj: jthrowable) callconv(.c) jint = null,
    ThrowNew: ?*const fn (env: [*c]JNIEnv, clazz: jclass, msg: [*c]const u8) callconv(.c) jint = null,
    ExceptionOccurred: ?*const fn (env: [*c]JNIEnv) callconv(.c) jthrowable = null,
    ExceptionDescribe: ?*const fn (env: [*c]JNIEnv) callconv(.c) void = null,
    ExceptionClear: ?*const fn (env: [*c]JNIEnv) callconv(.c) void = null,
    FatalError: ?*const fn (env: [*c]JNIEnv, msg: [*c]const u8) callconv(.c) void = null,
    PushLocalFrame: ?*const fn (env: [*c]JNIEnv, capacity: jint) callconv(.c) jint = null,
    PopLocalFrame: ?*const fn (env: [*c]JNIEnv, result: jobject) callconv(.c) jobject = null,
    NewGlobalRef: ?*const fn (env: [*c]JNIEnv, lobj: jobject) callconv(.c) jobject = null,
    DeleteGlobalRef: ?*const fn (env: [*c]JNIEnv, gref: jobject) callconv(.c) void = null,
    DeleteLocalRef: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) void = null,
    IsSameObject: ?*const fn (env: [*c]JNIEnv, obj1: jobject, obj2: jobject) callconv(.c) jboolean = null,
    NewLocalRef: ?*const fn (env: [*c]JNIEnv, ref: jobject) callconv(.c) jobject = null,
    EnsureLocalCapacity: ?*const fn (env: [*c]JNIEnv, capacity: jint) callconv(.c) jint = null,
    AllocObject: ?*const fn (env: [*c]JNIEnv, clazz: jclass) callconv(.c) jobject = null,
    NewObject: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jobject = null,
    NewObjectV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jobject = null,
    NewObjectA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jobject = null,
    GetObjectClass: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jclass = null,
    IsInstanceOf: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass) callconv(.c) jboolean = null,
    GetMethodID: ?*const fn (env: [*c]JNIEnv, clazz: jclass, name: [*c]const u8, sig: [*c]const u8) callconv(.c) jmethodID = null,
    CallObjectMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jobject = null,
    CallObjectMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jobject = null,
    CallObjectMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jobject = null,
    CallBooleanMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jboolean = null,
    CallBooleanMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jboolean = null,
    CallBooleanMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jboolean = null,
    CallByteMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jbyte = null,
    CallByteMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jbyte = null,
    CallByteMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jbyte = null,
    CallCharMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jchar = null,
    CallCharMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jchar = null,
    CallCharMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jchar = null,
    CallShortMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jshort = null,
    CallShortMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jshort = null,
    CallShortMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jshort = null,
    CallIntMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jint = null,
    CallIntMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jint = null,
    CallIntMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jint = null,
    CallLongMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jlong = null,
    CallLongMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jlong = null,
    CallLongMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jlong = null,
    CallFloatMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jfloat = null,
    CallFloatMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jfloat = null,
    CallFloatMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jfloat = null,
    CallDoubleMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) jdouble = null,
    CallDoubleMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jdouble = null,
    CallDoubleMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jdouble = null,
    CallVoidMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, ...) callconv(.c) void = null,
    CallVoidMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) void = null,
    CallVoidMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) void = null,
    CallNonvirtualObjectMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jobject = null,
    CallNonvirtualObjectMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jobject = null,
    CallNonvirtualObjectMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jobject = null,
    CallNonvirtualBooleanMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jboolean = null,
    CallNonvirtualBooleanMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jboolean = null,
    CallNonvirtualBooleanMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jboolean = null,
    CallNonvirtualByteMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jbyte = null,
    CallNonvirtualByteMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jbyte = null,
    CallNonvirtualByteMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jbyte = null,
    CallNonvirtualCharMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jchar = null,
    CallNonvirtualCharMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jchar = null,
    CallNonvirtualCharMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jchar = null,
    CallNonvirtualShortMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jshort = null,
    CallNonvirtualShortMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jshort = null,
    CallNonvirtualShortMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jshort = null,
    CallNonvirtualIntMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jint = null,
    CallNonvirtualIntMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jint = null,
    CallNonvirtualIntMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jint = null,
    CallNonvirtualLongMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jlong = null,
    CallNonvirtualLongMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jlong = null,
    CallNonvirtualLongMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jlong = null,
    CallNonvirtualFloatMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jfloat = null,
    CallNonvirtualFloatMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jfloat = null,
    CallNonvirtualFloatMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jfloat = null,
    CallNonvirtualDoubleMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jdouble = null,
    CallNonvirtualDoubleMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jdouble = null,
    CallNonvirtualDoubleMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jdouble = null,
    CallNonvirtualVoidMethod: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, ...) callconv(.c) void = null,
    CallNonvirtualVoidMethodV: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) void = null,
    CallNonvirtualVoidMethodA: ?*const fn (env: [*c]JNIEnv, obj: jobject, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) void = null,
    GetFieldID: ?*const fn (env: [*c]JNIEnv, clazz: jclass, name: [*c]const u8, sig: [*c]const u8) callconv(.c) jfieldID = null,
    GetObjectField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jobject = null,
    GetBooleanField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jboolean = null,
    GetByteField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jbyte = null,
    GetCharField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jchar = null,
    GetShortField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jshort = null,
    GetIntField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jint = null,
    GetLongField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jlong = null,
    GetFloatField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jfloat = null,
    GetDoubleField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID) callconv(.c) jdouble = null,
    SetObjectField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jobject) callconv(.c) void = null,
    SetBooleanField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jboolean) callconv(.c) void = null,
    SetByteField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jbyte) callconv(.c) void = null,
    SetCharField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jchar) callconv(.c) void = null,
    SetShortField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jshort) callconv(.c) void = null,
    SetIntField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jint) callconv(.c) void = null,
    SetLongField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jlong) callconv(.c) void = null,
    SetFloatField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jfloat) callconv(.c) void = null,
    SetDoubleField: ?*const fn (env: [*c]JNIEnv, obj: jobject, fieldID: jfieldID, val: jdouble) callconv(.c) void = null,
    GetStaticMethodID: ?*const fn (env: [*c]JNIEnv, clazz: jclass, name: [*c]const u8, sig: [*c]const u8) callconv(.c) jmethodID = null,
    CallStaticObjectMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jobject = null,
    CallStaticObjectMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jobject = null,
    CallStaticObjectMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jobject = null,
    CallStaticBooleanMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jboolean = null,
    CallStaticBooleanMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jboolean = null,
    CallStaticBooleanMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jboolean = null,
    CallStaticByteMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jbyte = null,
    CallStaticByteMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jbyte = null,
    CallStaticByteMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jbyte = null,
    CallStaticCharMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jchar = null,
    CallStaticCharMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jchar = null,
    CallStaticCharMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jchar = null,
    CallStaticShortMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jshort = null,
    CallStaticShortMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jshort = null,
    CallStaticShortMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jshort = null,
    CallStaticIntMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jint = null,
    CallStaticIntMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jint = null,
    CallStaticIntMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jint = null,
    CallStaticLongMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jlong = null,
    CallStaticLongMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jlong = null,
    CallStaticLongMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jlong = null,
    CallStaticFloatMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jfloat = null,
    CallStaticFloatMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jfloat = null,
    CallStaticFloatMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jfloat = null,
    CallStaticDoubleMethod: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, ...) callconv(.c) jdouble = null,
    CallStaticDoubleMethodV: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) jdouble = null,
    CallStaticDoubleMethodA: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) jdouble = null,
    CallStaticVoidMethod: ?*const fn (env: [*c]JNIEnv, cls: jclass, methodID: jmethodID, ...) callconv(.c) void = null,
    CallStaticVoidMethodV: ?*const fn (env: [*c]JNIEnv, cls: jclass, methodID: jmethodID, args: [*c]struct___va_list_tag_1) callconv(.c) void = null,
    CallStaticVoidMethodA: ?*const fn (env: [*c]JNIEnv, cls: jclass, methodID: jmethodID, args: [*c]const jvalue) callconv(.c) void = null,
    GetStaticFieldID: ?*const fn (env: [*c]JNIEnv, clazz: jclass, name: [*c]const u8, sig: [*c]const u8) callconv(.c) jfieldID = null,
    GetStaticObjectField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jobject = null,
    GetStaticBooleanField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jboolean = null,
    GetStaticByteField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jbyte = null,
    GetStaticCharField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jchar = null,
    GetStaticShortField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jshort = null,
    GetStaticIntField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jint = null,
    GetStaticLongField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jlong = null,
    GetStaticFloatField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jfloat = null,
    GetStaticDoubleField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID) callconv(.c) jdouble = null,
    SetStaticObjectField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jobject) callconv(.c) void = null,
    SetStaticBooleanField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jboolean) callconv(.c) void = null,
    SetStaticByteField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jbyte) callconv(.c) void = null,
    SetStaticCharField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jchar) callconv(.c) void = null,
    SetStaticShortField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jshort) callconv(.c) void = null,
    SetStaticIntField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jint) callconv(.c) void = null,
    SetStaticLongField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jlong) callconv(.c) void = null,
    SetStaticFloatField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jfloat) callconv(.c) void = null,
    SetStaticDoubleField: ?*const fn (env: [*c]JNIEnv, clazz: jclass, fieldID: jfieldID, value: jdouble) callconv(.c) void = null,
    NewString: ?*const fn (env: [*c]JNIEnv, unicode: [*c]const jchar, len: jsize) callconv(.c) jstring = null,
    GetStringLength: ?*const fn (env: [*c]JNIEnv, str: jstring) callconv(.c) jsize = null,
    GetStringChars: ?*const fn (env: [*c]JNIEnv, str: jstring, isCopy: [*c]jboolean) callconv(.c) [*c]const jchar = null,
    ReleaseStringChars: ?*const fn (env: [*c]JNIEnv, str: jstring, chars: [*c]const jchar) callconv(.c) void = null,
    NewStringUTF: ?*const fn (env: [*c]JNIEnv, utf: [*c]const u8) callconv(.c) jstring = null,
    GetStringUTFLength: ?*const fn (env: [*c]JNIEnv, str: jstring) callconv(.c) jsize = null,
    GetStringUTFChars: ?*const fn (env: [*c]JNIEnv, str: jstring, isCopy: [*c]jboolean) callconv(.c) [*c]const u8 = null,
    ReleaseStringUTFChars: ?*const fn (env: [*c]JNIEnv, str: jstring, chars: [*c]const u8) callconv(.c) void = null,
    GetArrayLength: ?*const fn (env: [*c]JNIEnv, array: jarray) callconv(.c) jsize = null,
    NewObjectArray: ?*const fn (env: [*c]JNIEnv, len: jsize, clazz: jclass, init: jobject) callconv(.c) jobjectArray = null,
    GetObjectArrayElement: ?*const fn (env: [*c]JNIEnv, array: jobjectArray, index: jsize) callconv(.c) jobject = null,
    SetObjectArrayElement: ?*const fn (env: [*c]JNIEnv, array: jobjectArray, index: jsize, val: jobject) callconv(.c) void = null,
    NewBooleanArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jbooleanArray = null,
    NewByteArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jbyteArray = null,
    NewCharArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jcharArray = null,
    NewShortArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jshortArray = null,
    NewIntArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jintArray = null,
    NewLongArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jlongArray = null,
    NewFloatArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jfloatArray = null,
    NewDoubleArray: ?*const fn (env: [*c]JNIEnv, len: jsize) callconv(.c) jdoubleArray = null,
    GetBooleanArrayElements: ?*const fn (env: [*c]JNIEnv, array: jbooleanArray, isCopy: [*c]jboolean) callconv(.c) [*c]jboolean = null,
    GetByteArrayElements: ?*const fn (env: [*c]JNIEnv, array: jbyteArray, isCopy: [*c]jboolean) callconv(.c) [*c]jbyte = null,
    GetCharArrayElements: ?*const fn (env: [*c]JNIEnv, array: jcharArray, isCopy: [*c]jboolean) callconv(.c) [*c]jchar = null,
    GetShortArrayElements: ?*const fn (env: [*c]JNIEnv, array: jshortArray, isCopy: [*c]jboolean) callconv(.c) [*c]jshort = null,
    GetIntArrayElements: ?*const fn (env: [*c]JNIEnv, array: jintArray, isCopy: [*c]jboolean) callconv(.c) [*c]jint = null,
    GetLongArrayElements: ?*const fn (env: [*c]JNIEnv, array: jlongArray, isCopy: [*c]jboolean) callconv(.c) [*c]jlong = null,
    GetFloatArrayElements: ?*const fn (env: [*c]JNIEnv, array: jfloatArray, isCopy: [*c]jboolean) callconv(.c) [*c]jfloat = null,
    GetDoubleArrayElements: ?*const fn (env: [*c]JNIEnv, array: jdoubleArray, isCopy: [*c]jboolean) callconv(.c) [*c]jdouble = null,
    ReleaseBooleanArrayElements: ?*const fn (env: [*c]JNIEnv, array: jbooleanArray, elems: [*c]jboolean, mode: jint) callconv(.c) void = null,
    ReleaseByteArrayElements: ?*const fn (env: [*c]JNIEnv, array: jbyteArray, elems: [*c]jbyte, mode: jint) callconv(.c) void = null,
    ReleaseCharArrayElements: ?*const fn (env: [*c]JNIEnv, array: jcharArray, elems: [*c]jchar, mode: jint) callconv(.c) void = null,
    ReleaseShortArrayElements: ?*const fn (env: [*c]JNIEnv, array: jshortArray, elems: [*c]jshort, mode: jint) callconv(.c) void = null,
    ReleaseIntArrayElements: ?*const fn (env: [*c]JNIEnv, array: jintArray, elems: [*c]jint, mode: jint) callconv(.c) void = null,
    ReleaseLongArrayElements: ?*const fn (env: [*c]JNIEnv, array: jlongArray, elems: [*c]jlong, mode: jint) callconv(.c) void = null,
    ReleaseFloatArrayElements: ?*const fn (env: [*c]JNIEnv, array: jfloatArray, elems: [*c]jfloat, mode: jint) callconv(.c) void = null,
    ReleaseDoubleArrayElements: ?*const fn (env: [*c]JNIEnv, array: jdoubleArray, elems: [*c]jdouble, mode: jint) callconv(.c) void = null,
    GetBooleanArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jbooleanArray, start: jsize, l: jsize, buf: [*c]jboolean) callconv(.c) void = null,
    GetByteArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jbyteArray, start: jsize, len: jsize, buf: [*c]jbyte) callconv(.c) void = null,
    GetCharArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jcharArray, start: jsize, len: jsize, buf: [*c]jchar) callconv(.c) void = null,
    GetShortArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jshortArray, start: jsize, len: jsize, buf: [*c]jshort) callconv(.c) void = null,
    GetIntArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jintArray, start: jsize, len: jsize, buf: [*c]jint) callconv(.c) void = null,
    GetLongArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jlongArray, start: jsize, len: jsize, buf: [*c]jlong) callconv(.c) void = null,
    GetFloatArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jfloatArray, start: jsize, len: jsize, buf: [*c]jfloat) callconv(.c) void = null,
    GetDoubleArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jdoubleArray, start: jsize, len: jsize, buf: [*c]jdouble) callconv(.c) void = null,
    SetBooleanArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jbooleanArray, start: jsize, l: jsize, buf: [*c]const jboolean) callconv(.c) void = null,
    SetByteArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jbyteArray, start: jsize, len: jsize, buf: [*c]const jbyte) callconv(.c) void = null,
    SetCharArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jcharArray, start: jsize, len: jsize, buf: [*c]const jchar) callconv(.c) void = null,
    SetShortArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jshortArray, start: jsize, len: jsize, buf: [*c]const jshort) callconv(.c) void = null,
    SetIntArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jintArray, start: jsize, len: jsize, buf: [*c]const jint) callconv(.c) void = null,
    SetLongArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jlongArray, start: jsize, len: jsize, buf: [*c]const jlong) callconv(.c) void = null,
    SetFloatArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jfloatArray, start: jsize, len: jsize, buf: [*c]const jfloat) callconv(.c) void = null,
    SetDoubleArrayRegion: ?*const fn (env: [*c]JNIEnv, array: jdoubleArray, start: jsize, len: jsize, buf: [*c]const jdouble) callconv(.c) void = null,
    RegisterNatives: ?*const fn (env: [*c]JNIEnv, clazz: jclass, methods: [*c]const JNINativeMethod, nMethods: jint) callconv(.c) jint = null,
    UnregisterNatives: ?*const fn (env: [*c]JNIEnv, clazz: jclass) callconv(.c) jint = null,
    MonitorEnter: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jint = null,
    MonitorExit: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jint = null,
    GetJavaVM: ?*const fn (env: [*c]JNIEnv, vm: [*c][*c]JavaVM) callconv(.c) jint = null,
    GetStringRegion: ?*const fn (env: [*c]JNIEnv, str: jstring, start: jsize, len: jsize, buf: [*c]jchar) callconv(.c) void = null,
    GetStringUTFRegion: ?*const fn (env: [*c]JNIEnv, str: jstring, start: jsize, len: jsize, buf: [*c]u8) callconv(.c) void = null,
    GetPrimitiveArrayCritical: ?*const fn (env: [*c]JNIEnv, array: jarray, isCopy: [*c]jboolean) callconv(.c) ?*anyopaque = null,
    ReleasePrimitiveArrayCritical: ?*const fn (env: [*c]JNIEnv, array: jarray, carray: ?*anyopaque, mode: jint) callconv(.c) void = null,
    GetStringCritical: ?*const fn (env: [*c]JNIEnv, string: jstring, isCopy: [*c]jboolean) callconv(.c) [*c]const jchar = null,
    ReleaseStringCritical: ?*const fn (env: [*c]JNIEnv, string: jstring, cstring: [*c]const jchar) callconv(.c) void = null,
    NewWeakGlobalRef: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jweak = null,
    DeleteWeakGlobalRef: ?*const fn (env: [*c]JNIEnv, ref: jweak) callconv(.c) void = null,
    ExceptionCheck: ?*const fn (env: [*c]JNIEnv) callconv(.c) jboolean = null,
    NewDirectByteBuffer: ?*const fn (env: [*c]JNIEnv, address: ?*anyopaque, capacity: jlong) callconv(.c) jobject = null,
    GetDirectBufferAddress: ?*const fn (env: [*c]JNIEnv, buf: jobject) callconv(.c) ?*anyopaque = null,
    GetDirectBufferCapacity: ?*const fn (env: [*c]JNIEnv, buf: jobject) callconv(.c) jlong = null,
    GetObjectRefType: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jobjectRefType = null,
    GetModule: ?*const fn (env: [*c]JNIEnv, clazz: jclass) callconv(.c) jobject = null,
    IsVirtualThread: ?*const fn (env: [*c]JNIEnv, obj: jobject) callconv(.c) jboolean = null,
};
pub const struct_JNIEnv_ = extern struct {
    functions: [*c]const struct_JNINativeInterface_ = null,
};
pub const struct_JavaVM_ = extern struct {
    functions: [*c]const struct_JNIInvokeInterface_ = null,
};
pub const struct_JavaVMOption = extern struct {
    optionString: [*c]u8 = null,
    extraInfo: ?*anyopaque = null,
};
pub const JavaVMOption = struct_JavaVMOption;
pub const struct_JavaVMInitArgs = extern struct {
    version: jint = 0,
    nOptions: jint = 0,
    options: [*c]JavaVMOption = null,
    ignoreUnrecognized: jboolean = 0,
};
pub const JavaVMInitArgs = struct_JavaVMInitArgs;
pub const struct_JavaVMAttachArgs = extern struct {
    version: jint = 0,
    name: [*c]u8 = null,
    group: jobject = null,
};
pub const JavaVMAttachArgs = struct_JavaVMAttachArgs;
pub extern fn JNI_GetDefaultJavaVMInitArgs(args: ?*anyopaque) jint;
pub extern fn JNI_CreateJavaVM(pvm: [*c][*c]JavaVM, penv: [*c]?*anyopaque, args: ?*anyopaque) jint;
pub extern fn JNI_GetCreatedJavaVMs([*c][*c]JavaVM, jsize, [*c]jsize) jint;
pub extern fn JNI_OnLoad(vm: [*c]JavaVM, reserved: ?*anyopaque) jint;
pub extern fn JNI_OnUnload(vm: [*c]JavaVM, reserved: ?*anyopaque) void;

pub const __VERSION__ = "Aro aro-zig";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __AES__ = @as(c_int, 1);
pub const __PCLMUL__ = @as(c_int, 1);
pub const __POPCNT__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __XSAVE__ = @as(c_int, 1);
pub const __XSAVEOPT__ = @as(c_int, 1);
pub const __CRC32__ = @as(c_int, 1);
pub const __AVX__ = @as(c_int, 1);
pub const __SSE4_2__ = @as(c_int, 1);
pub const __SSE4_1__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:129:9
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:132:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:158:9
pub const __INT64_C = __helpers.L_SUFFIX;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:183:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:192:9
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const _JAVASOFT_JNI_H_ = "";
pub const _STDIO_H = @as(c_int, 1);
pub const _FEATURES_H = @as(c_int, 1);
pub const __KERNEL_STRICT_NAMES = "";
pub inline fn __GNUC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub inline fn __glibc_clang_prereq(maj: anytype, min: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &maj;
    _ = &min;
    return @as(c_int, 0);
}
pub const __GLIBC_USE = @compileError("unable to translate macro: undefined identifier `__GLIBC_USE_`");
// /usr/include/features.h:188:9
pub const _DEFAULT_SOURCE = @as(c_int, 1);
pub const __GLIBC_USE_ISOC2X = @as(c_int, 0);
pub const __USE_ISOC11 = @as(c_int, 1);
pub const __USE_POSIX_IMPLICITLY = @as(c_int, 1);
pub const _POSIX_SOURCE = @as(c_int, 1);
pub const _POSIX_C_SOURCE = @as(c_long, 200809);
pub const __USE_POSIX = @as(c_int, 1);
pub const __USE_POSIX2 = @as(c_int, 1);
pub const __USE_POSIX199309 = @as(c_int, 1);
pub const __USE_POSIX199506 = @as(c_int, 1);
pub const __USE_XOPEN2K = @as(c_int, 1);
pub const __USE_ISOC95 = @as(c_int, 1);
pub const __USE_ISOC99 = @as(c_int, 1);
pub const __USE_XOPEN2K8 = @as(c_int, 1);
pub const _ATFILE_SOURCE = @as(c_int, 1);
pub const __WORDSIZE = @as(c_int, 64);
pub const __WORDSIZE_TIME64_COMPAT32 = @as(c_int, 1);
pub const __SYSCALL_WORDSIZE = @as(c_int, 64);
pub const __TIMESIZE = __WORDSIZE;
pub const __USE_MISC = @as(c_int, 1);
pub const __USE_ATFILE = @as(c_int, 1);
pub const __USE_FORTIFY_LEVEL = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_GETS = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_SCANF = @as(c_int, 0);
pub const __GLIBC_USE_C2X_STRTOL = @as(c_int, 0);
pub const _STDC_PREDEF_H = @as(c_int, 1);
pub const __STDC_IEC_559__ = @as(c_int, 1);
pub const __STDC_IEC_60559_BFP__ = @as(c_long, 201404);
pub const __STDC_IEC_559_COMPLEX__ = @as(c_int, 1);
pub const __STDC_IEC_60559_COMPLEX__ = @as(c_long, 201404);
pub const __STDC_ISO_10646__ = @as(c_long, 201706);
pub const __GNU_LIBRARY__ = @as(c_int, 6);
pub const __GLIBC__ = @as(c_int, 2);
pub const __GLIBC_MINOR__ = @as(c_int, 39);
pub inline fn __GLIBC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub const _SYS_CDEFS_H = @as(c_int, 1);
pub const __glibc_has_attribute = @compileError("unable to translate macro: undefined identifier `__has_attribute`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:45:10
pub inline fn __glibc_has_builtin(name: anytype) @TypeOf(__builtin.has_builtin(name)) {
    _ = &name;
    return __builtin.has_builtin(name);
}
pub const __glibc_has_extension = @compileError("unable to translate macro: undefined identifier `__has_extension`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:55:10
pub const __LEAF = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:65:11
pub const __LEAF_ATTR = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:66:11
pub const __THROW = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:79:11
pub const __THROWNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:80:11
pub const __NTH = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:81:11
pub const __NTHNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:82:11
pub const __COLD = @compileError("unable to translate macro: undefined identifier `__cold__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:102:11
pub inline fn __P(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub inline fn __PMT(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub const __CONCAT = @compileError("unable to translate C expr: unexpected token '##'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:131:9
pub const __STRING = @compileError("unable to translate C expr: unexpected token ''");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:132:9
pub const __ptr_t = ?*anyopaque;
pub const __BEGIN_DECLS = "";
pub const __END_DECLS = "";
pub inline fn __bos(ptr: anytype) @TypeOf(__builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1))) {
    _ = &ptr;
    return __builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1));
}
pub inline fn __bos0(ptr: anytype) @TypeOf(__builtin.object_size(ptr, @as(c_int, 0))) {
    _ = &ptr;
    return __builtin.object_size(ptr, @as(c_int, 0));
}
pub inline fn __glibc_objsize0(__o: anytype) @TypeOf(__bos0(__o)) {
    _ = &__o;
    return __bos0(__o);
}
pub inline fn __glibc_objsize(__o: anytype) @TypeOf(__bos(__o)) {
    _ = &__o;
    return __bos(__o);
}
pub const __warnattr = @compileError("unable to translate macro: undefined identifier `__warning__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:212:10
pub const __errordecl = @compileError("unable to translate macro: undefined identifier `__error__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:213:10
pub const __flexarr = @compileError("unable to translate C expr: unexpected token '['");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:225:10
pub const __glibc_c99_flexarr_available = @as(c_int, 1);
pub const __REDIRECT = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:256:10
pub const __REDIRECT_NTH = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:263:11
pub const __REDIRECT_NTHNL = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:265:11
pub const __ASMNAME = @compileError("unable to translate macro: undefined identifier `__USER_LABEL_PREFIX__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:268:10
pub inline fn __ASMNAME2(prefix: anytype, cname: anytype) @TypeOf(__STRING(prefix) ++ cname) {
    _ = &prefix;
    _ = &cname;
    return __STRING(prefix) ++ cname;
}
pub const __REDIRECT_FORTIFY = __REDIRECT;
pub const __REDIRECT_FORTIFY_NTH = __REDIRECT_NTH;
pub const __attribute_malloc__ = @compileError("unable to translate macro: undefined identifier `__malloc__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:298:10
pub const __attribute_alloc_size__ = @compileError("unable to translate macro: undefined identifier `__alloc_size__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:306:10
pub const __attribute_alloc_align__ = @compileError("unable to translate macro: undefined identifier `__alloc_align__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:315:10
pub const __attribute_pure__ = @compileError("unable to translate macro: undefined identifier `__pure__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:325:10
pub const __attribute_const__ = @compileError("unable to translate C expr: unexpected token '__attribute__'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:332:10
pub const __attribute_maybe_unused__ = @compileError("unable to translate macro: undefined identifier `__unused__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:338:10
pub const __attribute_used__ = @compileError("unable to translate macro: undefined identifier `__used__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:347:10
pub const __attribute_noinline__ = @compileError("unable to translate macro: undefined identifier `__noinline__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:348:10
pub const __attribute_deprecated__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:356:10
pub const __attribute_deprecated_msg__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:366:10
pub const __attribute_format_arg__ = @compileError("unable to translate macro: undefined identifier `__format_arg__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:379:10
pub const __attribute_format_strfmon__ = @compileError("unable to translate macro: undefined identifier `__format__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:389:10
pub const __attribute_nonnull__ = @compileError("unable to translate macro: undefined identifier `__nonnull__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:401:11
pub inline fn __nonnull(params: anytype) @TypeOf(__attribute_nonnull__(params)) {
    _ = &params;
    return __attribute_nonnull__(params);
}
pub const __returns_nonnull = @compileError("unable to translate macro: undefined identifier `__returns_nonnull__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:414:10
pub const __attribute_warn_unused_result__ = @compileError("unable to translate macro: undefined identifier `__warn_unused_result__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:423:10
pub const __wur = "";
pub const __always_inline = @compileError("unable to translate macro: undefined identifier `__always_inline__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:441:10
pub const __attribute_artificial__ = @compileError("unable to translate macro: undefined identifier `__artificial__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:450:10
pub const __extern_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:472:11
pub const __extern_always_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:473:11
pub const __fortify_function = __extern_always_inline ++ __attribute_artificial__;
pub const __va_arg_pack = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:484:10
pub const __va_arg_pack_len = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack_len`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:485:10
pub const __restrict_arr = @compileError("unable to translate C expr: unexpected token '__restrict'");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:512:10
pub inline fn __glibc_unlikely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 0))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 0));
}
pub inline fn __glibc_likely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 1))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 1));
}
pub const __attribute_nonstring__ = "";
pub inline fn __attribute_copy__(arg: anytype) void {
    _ = &arg;
    return;
}
pub const __LDOUBLE_REDIRECTS_TO_FLOAT128_ABI = @as(c_int, 0);
pub inline fn __LDBL_REDIR1(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR(name: anytype, proto: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR1_NTH(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR_NTH(name: anytype, proto: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR2_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __LDBL_REDIR_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __REDIRECT_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT(name, proto, alias);
}
pub inline fn __REDIRECT_NTH_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT_NTH(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT_NTH(name, proto, alias);
}
pub const __glibc_macro_warning1 = @compileError("unable to translate macro: undefined identifier `_Pragma`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:653:10
pub const __glibc_macro_warning = @compileError("unable to translate macro: undefined identifier `GCC`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:654:10
pub const __HAVE_GENERIC_SELECTION = @as(c_int, 1);
pub inline fn __fortified_attr_access(a: anytype, o: anytype, s: anytype) void {
    _ = &a;
    _ = &o;
    _ = &s;
    return;
}
pub inline fn __attr_access(x: anytype) void {
    _ = &x;
    return;
}
pub inline fn __attr_access_none(argno: anytype) void {
    _ = &argno;
    return;
}
pub inline fn __attr_dealloc(dealloc: anytype, argno: anytype) void {
    _ = &dealloc;
    _ = &argno;
    return;
}
pub const __attr_dealloc_free = "";
pub const __attribute_returns_twice__ = @compileError("unable to translate macro: undefined identifier `__returns_twice__`");
// /usr/include/x86_64-linux-gnu/sys/cdefs.h:718:10
pub const __stub___compat_bdflush = "";
pub const __stub_chflags = "";
pub const __stub_fchflags = "";
pub const __stub_gtty = "";
pub const __stub_revoke = "";
pub const __stub_setlogin = "";
pub const __stub_sigreturn = "";
pub const __stub_stty = "";
pub const __GLIBC_USE_LIB_EXT2 = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_BFP_EXT_C2X = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT_C2X = @as(c_int, 0);
pub const __GLIBC_USE_IEC_60559_TYPES_EXT = @as(c_int, 0);
pub const __need_size_t = "";
pub const __need_NULL = "";
pub const __STDC_VERSION_STDDEF_H__ = @as(c_long, 202311);
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const offsetof = @compileError("unable to translate macro: undefined identifier `__builtin_offsetof`");
// /snap/zig/17198/lib/compiler/aro/include/stddef.h:18:9
pub const __need___va_list = "";
pub const __STDC_VERSION_STDARG_H__ = @as(c_int, 0);
pub const va_start = @compileError("unable to translate macro: undefined identifier `__builtin_va_start`");
// /snap/zig/17198/lib/compiler/aro/include/stdarg.h:12:9
pub const va_end = @compileError("unable to translate macro: undefined identifier `__builtin_va_end`");
// /snap/zig/17198/lib/compiler/aro/include/stdarg.h:14:9
pub const va_arg = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg`");
// /snap/zig/17198/lib/compiler/aro/include/stdarg.h:15:9
pub const __va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /snap/zig/17198/lib/compiler/aro/include/stdarg.h:18:9
pub const va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /snap/zig/17198/lib/compiler/aro/include/stdarg.h:22:9
pub const __GNUC_VA_LIST = @as(c_int, 1);
pub const _BITS_TYPES_H = @as(c_int, 1);
pub const __S16_TYPE = c_short;
pub const __U16_TYPE = c_ushort;
pub const __S32_TYPE = c_int;
pub const __U32_TYPE = c_uint;
pub const __SLONGWORD_TYPE = c_long;
pub const __ULONGWORD_TYPE = c_ulong;
pub const __SQUAD_TYPE = c_long;
pub const __UQUAD_TYPE = c_ulong;
pub const __SWORD_TYPE = c_long;
pub const __UWORD_TYPE = c_ulong;
pub const __SLONG32_TYPE = c_int;
pub const __ULONG32_TYPE = c_uint;
pub const __S64_TYPE = c_long;
pub const __U64_TYPE = c_ulong;
pub const _BITS_TYPESIZES_H = @as(c_int, 1);
pub const __SYSCALL_SLONG_TYPE = __SLONGWORD_TYPE;
pub const __SYSCALL_ULONG_TYPE = __ULONGWORD_TYPE;
pub const __DEV_T_TYPE = __UQUAD_TYPE;
pub const __UID_T_TYPE = __U32_TYPE;
pub const __GID_T_TYPE = __U32_TYPE;
pub const __INO_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __INO64_T_TYPE = __UQUAD_TYPE;
pub const __MODE_T_TYPE = __U32_TYPE;
pub const __NLINK_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSWORD_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF64_T_TYPE = __SQUAD_TYPE;
pub const __PID_T_TYPE = __S32_TYPE;
pub const __RLIM_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __RLIM64_T_TYPE = __UQUAD_TYPE;
pub const __BLKCNT_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __BLKCNT64_T_TYPE = __SQUAD_TYPE;
pub const __FSBLKCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSBLKCNT64_T_TYPE = __UQUAD_TYPE;
pub const __FSFILCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSFILCNT64_T_TYPE = __UQUAD_TYPE;
pub const __ID_T_TYPE = __U32_TYPE;
pub const __CLOCK_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __TIME_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __USECONDS_T_TYPE = __U32_TYPE;
pub const __SUSECONDS_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __SUSECONDS64_T_TYPE = __SQUAD_TYPE;
pub const __DADDR_T_TYPE = __S32_TYPE;
pub const __KEY_T_TYPE = __S32_TYPE;
pub const __CLOCKID_T_TYPE = __S32_TYPE;
pub const __TIMER_T_TYPE = ?*anyopaque;
pub const __BLKSIZE_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __FSID_T_TYPE = @compileError("unable to translate macro: undefined identifier `__val`");
// /usr/include/x86_64-linux-gnu/bits/typesizes.h:73:9
pub const __SSIZE_T_TYPE = __SWORD_TYPE;
pub const __CPU_MASK_TYPE = __SYSCALL_ULONG_TYPE;
pub const __OFF_T_MATCHES_OFF64_T = @as(c_int, 1);
pub const __INO_T_MATCHES_INO64_T = @as(c_int, 1);
pub const __RLIM_T_MATCHES_RLIM64_T = @as(c_int, 1);
pub const __STATFS_MATCHES_STATFS64 = @as(c_int, 1);
pub const __KERNEL_OLD_TIMEVAL_MATCHES_TIMEVAL64 = @as(c_int, 1);
pub const __FD_SETSIZE = @as(c_int, 1024);
pub const _BITS_TIME64_H = @as(c_int, 1);
pub const __TIME64_T_TYPE = __TIME_T_TYPE;
pub const _____fpos_t_defined = @as(c_int, 1);
pub const ____mbstate_t_defined = @as(c_int, 1);
pub const _____fpos64_t_defined = @as(c_int, 1);
pub const ____FILE_defined = @as(c_int, 1);
pub const __FILE_defined = @as(c_int, 1);
pub const __struct_FILE_defined = @as(c_int, 1);
pub const __getc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h:102:9
pub const __putc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/x86_64-linux-gnu/bits/types/struct_FILE.h:106:9
pub const _IO_EOF_SEEN = @as(c_int, 0x0010);
pub inline fn __feof_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0);
}
pub const _IO_ERR_SEEN = @as(c_int, 0x0020);
pub inline fn __ferror_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0);
}
pub const _IO_USER_LOCK = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const __cookie_io_functions_t_defined = @as(c_int, 1);
pub const _VA_LIST_DEFINED = "";
pub const __off_t_defined = "";
pub const __ssize_t_defined = "";
pub const _IOFBF = @as(c_int, 0);
pub const _IOLBF = @as(c_int, 1);
pub const _IONBF = @as(c_int, 2);
pub const BUFSIZ = @as(c_int, 8192);
pub const EOF = -@as(c_int, 1);
pub const SEEK_SET = @as(c_int, 0);
pub const SEEK_CUR = @as(c_int, 1);
pub const SEEK_END = @as(c_int, 2);
pub const P_tmpdir = "/tmp";
pub const L_tmpnam = @as(c_int, 20);
pub const TMP_MAX = __helpers.promoteIntLiteral(c_int, 238328, .decimal);
pub const _BITS_STDIO_LIM_H = @as(c_int, 1);
pub const FILENAME_MAX = @as(c_int, 4096);
pub const L_ctermid = @as(c_int, 9);
pub const FOPEN_MAX = @as(c_int, 16);
pub const __attr_dealloc_fclose = __attr_dealloc(fclose, @as(c_int, 1));
pub const _BITS_FLOATN_H = "";
pub const __HAVE_FLOAT128 = @as(c_int, 1);
pub const __HAVE_DISTINCT_FLOAT128 = @as(c_int, 1);
pub const __HAVE_FLOAT64X = @as(c_int, 1);
pub const __HAVE_FLOAT64X_LONG_DOUBLE = @as(c_int, 1);
pub const __f128 = @compileError("unable to translate macro: undefined identifier `f128`");
// /usr/include/x86_64-linux-gnu/bits/floatn.h:65:12
pub const __CFLOAT128 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn.h:77:12
pub const _BITS_FLOATN_COMMON_H = "";
pub const __HAVE_FLOAT16 = @as(c_int, 0);
pub const __HAVE_FLOAT32 = @as(c_int, 1);
pub const __HAVE_FLOAT64 = @as(c_int, 1);
pub const __HAVE_FLOAT32X = @as(c_int, 1);
pub const __HAVE_FLOAT128X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT16 = __HAVE_FLOAT16;
pub const __HAVE_DISTINCT_FLOAT32 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT32X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT128X = __HAVE_FLOAT128X;
pub const __HAVE_FLOAT128_UNLIKE_LDBL = (__HAVE_DISTINCT_FLOAT128 != 0) and (__LDBL_MANT_DIG__ != @as(c_int, 113));
pub const __HAVE_FLOATN_NOT_TYPEDEF = @as(c_int, 1);
pub const __f32 = @compileError("unable to translate macro: undefined identifier `f32`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:93:12
pub const __f64 = @compileError("unable to translate macro: undefined identifier `f64`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:105:12
pub const __f32x = @compileError("unable to translate macro: undefined identifier `f32x`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:113:12
pub const __f64x = @compileError("unable to translate macro: undefined identifier `f64x`");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:125:12
pub const __CFLOAT32 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:151:12
pub const __CFLOAT64 = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:163:12
pub const __CFLOAT32X = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:171:12
pub const __CFLOAT64X = @compileError("unable to translate: invalid numeric type");
// /usr/include/x86_64-linux-gnu/bits/floatn-common.h:183:12
pub const _JAVASOFT_JNI_MD_H_ = "";
pub const JNIEXPORT = @compileError("unable to translate macro: undefined identifier `visibility`");
// /usr/lib/jvm/java-21-openjdk-amd64/include/linux/jni_md.h:38:15
pub const JNIIMPORT = @compileError("unable to translate macro: undefined identifier `visibility`");
// /usr/lib/jvm/java-21-openjdk-amd64/include/linux/jni_md.h:49:13
pub const JNICALL = "";
pub const JNI_FALSE = @as(c_int, 0);
pub const JNI_TRUE = @as(c_int, 1);
pub const JNI_OK = @as(c_int, 0);
pub const JNI_ERR = -@as(c_int, 1);
pub const JNI_EDETACHED = -@as(c_int, 2);
pub const JNI_EVERSION = -@as(c_int, 3);
pub const JNI_ENOMEM = -@as(c_int, 4);
pub const JNI_EEXIST = -@as(c_int, 5);
pub const JNI_EINVAL = -@as(c_int, 6);
pub const JNI_COMMIT = @as(c_int, 1);
pub const JNI_ABORT = @as(c_int, 2);
pub const JDK1_2 = "";
pub const JDK1_4 = "";
pub const _JNI_IMPORT_OR_EXPORT_ = JNIIMPORT;
pub const JNI_VERSION_1_1 = __helpers.promoteIntLiteral(c_int, 0x00010001, .hex);
pub const JNI_VERSION_1_2 = __helpers.promoteIntLiteral(c_int, 0x00010002, .hex);
pub const JNI_VERSION_1_4 = __helpers.promoteIntLiteral(c_int, 0x00010004, .hex);
pub const JNI_VERSION_1_6 = __helpers.promoteIntLiteral(c_int, 0x00010006, .hex);
pub const JNI_VERSION_1_8 = __helpers.promoteIntLiteral(c_int, 0x00010008, .hex);
pub const JNI_VERSION_9 = __helpers.promoteIntLiteral(c_int, 0x00090000, .hex);
pub const JNI_VERSION_10 = __helpers.promoteIntLiteral(c_int, 0x000a0000, .hex);
pub const JNI_VERSION_19 = __helpers.promoteIntLiteral(c_int, 0x00130000, .hex);
pub const JNI_VERSION_20 = __helpers.promoteIntLiteral(c_int, 0x00140000, .hex);
pub const JNI_VERSION_21 = __helpers.promoteIntLiteral(c_int, 0x00150000, .hex);
pub const _G_fpos_t = struct__G_fpos_t;
pub const _G_fpos64_t = struct__G_fpos64_t;
pub const _IO_marker = struct__IO_marker;
pub const _IO_codecvt = struct__IO_codecvt;
pub const _IO_wide_data = struct__IO_wide_data;
pub const _IO_FILE = struct__IO_FILE;
pub const _IO_cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const _jobject = struct__jobject;
pub const _jfieldID = struct__jfieldID;
pub const _jmethodID = struct__jmethodID;
pub const _jobjectType = enum__jobjectType;
pub const JNIInvokeInterface_ = struct_JNIInvokeInterface_;
pub const JNINativeInterface_ = struct_JNINativeInterface_;
pub const JNIEnv_ = struct_JNIEnv_;
pub const JavaVM_ = struct_JavaVM_;
