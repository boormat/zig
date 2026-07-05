const std = @import("../std.zig");
const builtin = @import("builtin");

pub const fd_t = i32;
pub const pid_t = i32;
pub const uid_t = []const u8;
pub const gid_t = []const u8;
pub const ino_t = struct {
};
pub const nlink_t = struct {
};

pub const heap = struct {
    const page_allocator = std.heap.brk_allocator;
};
pub const IFNAMESIZE = {};
pub const sockaddr = void;
pub const rusage = void;
pub const IOV_MAX = {};
pub const pollfd = void;
pub const clockid_t = void;
pub const msghdr_const = void;
pub const sa_family_t = void;
pub const timespec = void;
pub const UTIME = void;
pub const SOL = void;
pub const SOCK = void;
pub const SHUT = void;
pub const PROT = void;
pub const CLOCK = void;
pub const AF = void;
pub const Stat = void;
pub const getrandom = {};
pub const flock = {};
pub const clock_nanosleep = {};

pub const SIG = enum(u32) {
    NONE,
    STOP,
};
pub const MSG = struct {
    pub const OOB = 0;
    pub const PEEK = 0;
    pub const TRUNC = 0;
    pub const NOSIGNAL = 0;
};
pub const R_OK = 0;
pub const W_OK = 1;
pub const X_OK = 1;

pub const STDIN_FILENO = 0;
pub const STDOUT_FILENO = 1;
pub const STDERR_FILENO = 2;
pub const PATH_MAX = 1023;
pub const syscall_bits = switch (builtin.cpu.arch) {
    .x86_64 => @import("plan9/x86_64.zig"),
    else => @compileError("more plan9 syscall implementations (needs more inline asm in stage2"),
};
/// Ported from /sys/include/ape/errno.h
pub const E = enum(i16) {
    SUCCESS = 0,
    DOM = 1000,
    RANGE = 1001,
    PLAN9 = 1002,

    @"2BIG" = 1,
    ACCES = 2,
    AGAIN = 3,
    // WOULDBLOCK = 3, // TODO errno.h has 2 names for 3
    BADF = 4,
    BUSY = 5,
    CHILD = 6,
    DEADLK = 7,
    EXIST = 8,
    FAULT = 9,
    FBIG = 10,
    INTR = 11,
    INVAL = 12,
    IO = 13,
    ISDIR = 14,
    MFILE = 15,
    MLINK = 16,
    NAMETOOLONG = 17,
    NFILE = 18,
    NODEV = 19,
    NOENT = 20,
    NOEXEC = 21,
    NOLCK = 22,
    NOMEM = 23,
    NOSPC = 24,
    NOSYS = 25,
    NOTDIR = 26,
    NOTEMPTY = 27,
    NOTTY = 28,
    NXIO = 29,
    PERM = 30,
    PIPE = 31,
    ROFS = 32,
    SPIPE = 33,
    SRCH = 34,
    XDEV = 35,

    // bsd networking software
    NOTSOCK = 36,
    PROTONOSUPPORT = 37,
    // PROTOTYPE = 37, // TODO errno.h has two names for 37
    CONNREFUSED = 38,
    AFNOSUPPORT = 39,
    NOBUFS = 40,
    OPNOTSUPP = 41,
    ADDRINUSE = 42,
    DESTADDRREQ = 43,
    MSGSIZE = 44,
    NOPROTOOPT = 45,
    SOCKTNOSUPPORT = 46,
    PFNOSUPPORT = 47,
    ADDRNOTAVAIL = 48,
    NETDOWN = 49,
    NETUNREACH = 50,
    NETRESET = 51,
    CONNABORTED = 52,
    ISCONN = 53,
    NOTCONN = 54,
    SHUTDOWN = 55,
    TOOMANYREFS = 56,
    TIMEDOUT = 57,
    HOSTDOWN = 58,
    HOSTUNREACH = 59,
    GREG = 60,

    // These added in 1003.1b-1993
    CANCELED = 61,
    INPROGRESS = 62,

    // We just add these to be compatible with std.os, which uses them,
    // They should never get used.
    DQUOT,
    CONNRESET,
    OVERFLOW,
    LOOP,
    TXTBSY,
    ILSEQ,
};

pub const SEEK = struct {
    pub const SET = 0;
    pub const CUR = 1;
    pub const END = 2;
};


/// Get the errno from a syscall return value. SUCCESS means no error.
pub fn errno(r: usize) E {
    const signed_r: isize = @bitCast(r);
    const int = if (signed_r > -4096 and signed_r < 0) -signed_r else 0;
    return @enumFromInt(int);
}

// The max bytes that can be in the errstr buff
pub const ERRMAX = 128;
var errstr_buf: [ERRMAX]u8 = undefined;
/// Gets whatever the last errstr was
pub fn errstr() []const u8 {
    _ = syscall_bits.syscall2(.ERRSTR, @intFromPtr(&errstr_buf), ERRMAX);
    return std.mem.span(@as([*:0]u8, @ptrCast(&errstr_buf)));
}
pub const Plink = anyopaque;
pub const Tos = extern struct {
    /// Per process profiling
    prof: extern struct {
        /// known to be 0(ptr)
        pp: *Plink,
        /// known to be 4(ptr)
        next: *Plink,
        last: *Plink,
        first: *Plink,
        pid: i32,
        what: u32,
    },
    /// cycle clock frequency if there is one, 0 otherwise
    cyclefreq: u64,
    /// cycles spent in kernel
    kcycles: i64,
    /// cycles spent in process (kernel + user)
    pcycles: i64,
    /// might as well put the pid here
    pid: i32,
    clock: u32,
    // top of stack is here
};

pub var tos: *Tos = undefined; // set in start.zig
pub fn getpid() i32 {
    return tos.pid;
}
pub const sigset_t = c_long;
pub const siginfo_t = c_long;
// TODO plan9 doesn't have sigaction_fn. Sigaction is not a union, but we include it here to be compatible.
pub const Sigaction = extern struct {
    pub const handler_fn = *const fn (i32) callconv(.c) void;
    pub const sigaction_fn = *const fn (i32, *const siginfo_t, ?*anyopaque) callconv(.c) void;

    handler: extern union {
        handler: ?handler_fn,
        sigaction: ?sigaction_fn,
    },
    mask: sigset_t,
    flags: c_int,
};
pub const AT = struct {
    pub const FDCWD = -100;
    pub const SYMLINK_NOFOLLOW = 0;
    pub const SYMLINK_FOLLOW = 0;
    pub const REMOVEDIR = 0;
};
// Plan 9 doesn't do signals.  This is just needed to get through start.zig.
pub fn sigemptyset() sigset_t {
    return 0;
}
// TODO implement sigaction
// right now it is just a shim to allow using start.zig code
pub fn sigaction(sig: u6, noalias act: ?*const Sigaction, noalias oact: ?*Sigaction) usize {
    _ = oact;
    _ = act;
    _ = sig;
    return 0;
}
pub const SYS = enum(usize) {
    SYSR1 = 0,
    _ERRSTR = 1,
    BIND = 2,
    CHDIR = 3,
    CLOSE = 4,
    DUP = 5,
    ALARM = 6,
    EXEC = 7,
    EXITS = 8,
    _FSESSION = 9,
    FAUTH = 10,
    _FSTAT = 11,
    SEGBRK = 12,
    _MOUNT = 13,
    OPEN = 14,
    _READ = 15,
    OSEEK = 16,
    SLEEP = 17,
    _STAT = 18,
    RFORK = 19,
    _WRITE = 20,
    PIPE = 21,
    CREATE = 22,
    FD2PATH = 23,
    BRK_ = 24,
    REMOVE = 25,
    _WSTAT = 26,
    _FWSTAT = 27,
    NOTIFY = 28,
    NOTED = 29,
    SEGATTACH = 30,
    SEGDETACH = 31,
    SEGFREE = 32,
    SEGFLUSH = 33,
    RENDEZVOUS = 34,
    UNMOUNT = 35,
    _WAIT = 36,
    SEMACQUIRE = 37,
    SEMRELEASE = 38,
    SEEK = 39,
    FVERSION = 40,
    ERRSTR = 41,
    STAT = 42,
    FSTAT = 43,
    WSTAT = 44,
    FWSTAT = 45,
    MOUNT = 46,
    AWAIT = 47,
    PREAD = 50,
    PWRITE = 51,
    TSEMACQUIRE = 52,
    _NSEC = 53,
};

pub fn write(fd: fd_t, buf: [*]const u8, count: usize) usize {
    return syscall_bits.syscall4(.PWRITE, @bitCast(@as(isize, fd)), @intFromPtr(buf), count, @bitCast(@as(isize, -1)));
}
pub fn pwrite(fd: fd_t, buf: [*]const u8, count: usize, offset: isize) usize {
    return syscall_bits.syscall4(.PWRITE, @bitCast(@as(isize, fd)), @intFromPtr(buf), count, @bitCast(offset));
}

pub fn read(fd: fd_t, buf: [*]const u8, count: usize) usize {
    return syscall_bits.syscall4(.PREAD, @bitCast(@as(isize, fd)), @intFromPtr(buf), count, @bitCast(@as(isize, -1)));
}
pub fn pread(fd: fd_t, buf: [*]const u8, count: usize, offset: isize) usize {
    return syscall_bits.syscall4(.PREAD, @bitCast(@as(isize, fd)), @intFromPtr(buf), count, @bitCast(offset));
}

pub fn open(path: [*:0]const u8, flags: O, _: mode_t) usize {
    return syscall_bits.syscall2(.OPEN, @intFromPtr(path), @as(u32, @bitCast(flags)));
}

pub fn openat(dirfd: fd_t, path: [*:0]const u8, flags: O, mode: mode_t) usize {
    // only create supports perms
    if (dirfd == AT.FDCWD) { // openat(AT_FDCWD, ...) == open(...)
        return open(path, flags, mode);
    }
    var dir_path_buf: [std.fs.max_path_bytes]u8 = undefined;
    var total_path_buf: [std.fs.max_path_bytes + 1]u8 = undefined;
    const rc = fd2path(dirfd, &dir_path_buf);
    if (rc != 0) return rc;
    var fba = std.heap.FixedBufferAllocator.init(&total_path_buf);
    var alloc = fba.allocator();
    const dir_path = std.mem.span(@as([*:0]u8, @ptrCast(&dir_path_buf)));
    const total_path = std.fs.path.join(alloc, &.{ dir_path, std.mem.span(path) }) catch unreachable; // the allocation shouldn't fail because it should not exceed max_path_bytes
    fba.reset();
    const total_path_z = alloc.dupeZ(u8, total_path) catch unreachable; // should not exceed max_path_bytes + 1
    return open(total_path_z.ptr, flags, mode);
}

pub fn fd2path(fd: fd_t, buf: []u8) usize {
    return syscall_bits.syscall3(.FD2PATH, @bitCast(@as(isize, fd)), @intFromPtr(buf.ptr), buf.len);
}

pub fn create(path: [*:0]const u8, omode: mode_t, perms: usize) usize {
    return syscall_bits.syscall3(.CREATE, @intFromPtr(path), @bitCast(@as(isize, omode)), perms);
}

pub fn exit(status: u8) noreturn {
    if (status == 0) {
        exits(null);
    } else {
        // TODO plan9 does not have exit codes. You either exit with 0 or a string
        const arr: [1:0]u8 = .{status};
        exits(&arr);
    }
}

pub fn exits(status: ?[*:0]const u8) noreturn {
    _ = syscall_bits.syscall1(.EXITS, if (status) |s| @intFromPtr(s) else 0);
    unreachable;
}

pub fn close(fd: fd_t) usize {
    return syscall_bits.syscall1(.CLOSE, @bitCast(@as(isize, fd)));
}
pub const mode_t = i32;

pub const RF = packed struct(u32) {
    NAMEG: bool = false,
    ENVG: bool = false,
    FDG: bool = false,
    NOTEG: bool = false,
    PROC: bool = false,
    MEM: bool = false,
    NOWAIT: bool = false,
    _7: u3 = 0,
    CNAMEG: bool = false,
    CENVG: bool = false,
    CFDG: bool = false,
    REND: bool = false,
    NOMNT: bool = false,
    _: u17 = 0,
};

pub const ACCMODE = enum(u2) {
    RDONLY,
    WRONLY,
    RDWR,
    EXEC,
};

pub const O = packed struct(u32) {
    ACCMODE: ACCMODE = .RDONLY,
    _2: u2 = 0,
    TRUNC: bool = false,
    CLOEXEC: bool = false,
    RCLOSE: bool = false,
    _7: u5 = 0,
    EXCL: bool = false,
    _: u16 = 0,

    // fake for posix compat
    NONBLOCK: bool = false,
    NOFOLLOW: bool = false,
    DIRECTORY: bool = false,
};

pub const ExecData = struct {
    pub extern const etext: anyopaque;
    pub extern const edata: anyopaque;
    pub extern const end: anyopaque;
};

/// Brk sets the system's idea of the lowest bss location not
/// used by the program (called the break) to addr rounded up to
/// the next multiple of 8 bytes.  Locations not less than addr
/// and below the stack pointer may cause a memory violation if
/// accessed. -9front brk(2)
pub fn brk_(addr: usize) i32 {
    return @intCast(syscall_bits.syscall1(.BRK_, addr));
}
var bloc: usize = 0;
var bloc_max: usize = 0;

pub fn sbrk(n: usize) usize {
    if (bloc == 0) {
        // we are at the start
        bloc = @intFromPtr(&ExecData.end);
        bloc_max = @intFromPtr(&ExecData.end);
    }
    const bl = std.mem.alignForward(usize, bloc, std.heap.pageSize());
    const n_aligned = std.mem.alignForward(usize, n, std.heap.pageSize());
    if (bl + n_aligned > bloc_max) {
        // we need to allocate
        if (brk_(bl + n_aligned) < 0) return 0;
        bloc_max = bl + n_aligned;
    }
    bloc = bloc + n_aligned;
    return bl;
}

pub fn ftruncate(fd: fd_t, length: i64) usize {
    _ = fd; _ = length;
    @panic("TODO: implement ftruncate");
}

pub fn mkdirat(fd: fd_t, filename: [*:0]const u8, mode: mode_t) usize {
    _ = fd; _ = filename; _ = mode;
    @panic("TODO: implement mkdirat");
}

pub fn unlinkat(fd: fd_t, filename: [*:0]const u8, flags: i32) usize {
    _ = fd; _ = filename; _ = flags;
    @panic("TODO: implement unlinkat");
}

pub fn renameat(fd: fd_t, filename: [*:0]const u8, fd2: fd_t, filename2: [*:0]const u8) usize {
    _ = fd; _ = filename; _ = fd2; _ = filename2;
    return @as(usize, 0) -% @intFromEnum(E.XDEV);  // TODO: implement renameat
}

pub fn fsync(fd: fd_t) usize {
    _ = fd;
    return 0;  // TODO: implement fsync
}

pub fn symlinkat(target: [*:0]const u8, fd: fd_t, filename: [*:0]const u8) usize {
    _ = fd; _ = target; _ = filename;
    @panic("TODO: implement symlinkat");
}

pub fn readlinkat(fd: fd_t, path: [*:0]const u8, buf: [*]u8, len: usize) usize {
    _ = fd; _ = path; _ = buf; _ = len;
    @panic("TODO: implement readlinkat");
}

pub fn lseek(fd: fd_t, off: i64, whence: i32) usize {
    _ = fd; _ = off; _ = whence;
    @panic("TODO: implement lseek");
}

pub fn pipe(fds: *[2]fd_t) usize {
    _ = fds;
    @panic("TODO: implement pipe");
}

pub fn pipe2(fds: *[2]fd_t, flags: O) usize {
    _ = fds; _ = flags;
    @panic("TODO: implement pipe2");
}

pub fn fchdir(fd: fd_t) usize {
    _ = fd;
    @panic("TODO: implement fchdir");
}

pub fn chdir(path: [*:0]const u8) usize {
    _ = path;
    @panic("TODO: implement chdir");
}

pub fn execve(path: [*:0]const u8, args: [*:null]const ?[*:0]const u8, env: [*:null]const ?[*:0]const u8) usize {
    _ = path; _ = args; _ = env;
    @panic("TODO: implement execve");
}

pub fn fcntl(fd: fd_t, op: i32, val: usize) usize {
    _ = fd; _ = op; _ = val;
    @panic("TODO: implement fcntl");
}

pub fn ioctl(fd: fd_t, op: i32, val: usize) usize {
    _ = fd; _ = op; _ = val;
    @panic("TODO: implement ioctl");
}

pub fn fstatat(fd: fd_t, path: [*:0]const u8, buf: *Stat, flags: u32) usize {
    _ = fd; _ = path; _ = buf; _ = flags;
    @panic("TODO: implement fstatat");
}

pub fn fchmodat(fd: fd_t, path: [*:0]const u8, mode: mode_t, flags: u32) usize {
    _ = fd; _ = path; _ = mode; _ = flags;
    @panic("TODO: implement fchmodat");
}

pub fn kill(pid: pid_t, sig: SIG) usize {
    _ = pid; _ = sig;
    @panic("TODO: implement kill");
}

pub fn dup2(fd: fd_t, fd2: fd_t) usize {
    return syscall_bits.syscall2(.DUP, @as(u32, @bitCast(fd)), @as(u32, @bitCast(fd2)));
}

pub fn dup(fd: fd_t) usize {
    return syscall_bits.syscall2(.DUP, @as(u32, @bitCast(fd)), @bitCast(-1));
}

pub fn getcwd(buf: [*]u8, len: usize) usize {
    const res = open(".", .{}, 0);
    const fd: fd_t = @intCast(@as(isize, @bitCast(res)));
    if (fd < 0)
        return res;
    const n = fd2path(fd, buf[0..len]);
    _ = close(fd);
    return n;
}

pub fn rfork(flags: RF) usize {
    return syscall_bits.syscall1(.RFORK, @as(u32, @bitCast(flags)));
}
pub fn fork() usize {
    return rfork(.{ .PROC = true, .FDG = true, .REND = true });
}
pub fn setregid(real: gid_t, effective: gid_t) usize {
    _ = real; _ = effective;
    @panic("TODO: implement setregid");
}
pub fn setreuid(real: uid_t, effective: uid_t) usize {
    _ = real; _ = effective;
    @panic("TODO: implement setreuid");
}
pub fn setpgid(pid: pid_t, pgid: pid_t) usize {
    _ = pid; _ = pgid;
    @panic("TODO: implement setpgid");
}
