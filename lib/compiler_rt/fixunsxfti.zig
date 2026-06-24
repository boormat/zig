const builtin = @import("builtin");
const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const intFromFloat = @import("./int_from_float.zig").intFromFloat;

comptime {
    symbol(&__fixunsxfti, "__fixunsxfti");
}

pub fn __fixunsxfti(a: compiler_rt.f80.Abi) callconv(.c) u128 {
    return intFromFloat(u128, compiler_rt.f80.fromAbi(a));
}
