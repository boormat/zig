const compiler_rt = @import("../compiler_rt.zig");
const floatFromInt = @import("./float_from_int.zig").floatFromInt;
const symbol = @import("../compiler_rt.zig").symbol;

comptime {
    symbol(&__floatsixf, "__floatsixf");
}

fn __floatsixf(a: i32) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(floatFromInt(f80, a));
}
