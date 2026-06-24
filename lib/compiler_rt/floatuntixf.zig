const builtin = @import("builtin");
const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const floatFromInt = @import("./float_from_int.zig").floatFromInt;

comptime {
    symbol(&__floatuntixf, "__floatuntixf");
}

pub fn __floatuntixf(a: u128) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(floatFromInt(f80, a));
}
