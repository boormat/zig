const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const intFromFloat = @import("./int_from_float.zig").intFromFloat;

comptime {
    symbol(&__fixunsxfsi, "__fixunsxfsi");
}

fn __fixunsxfsi(a: compiler_rt.f80.Abi) callconv(.c) u32 {
    return intFromFloat(u32, compiler_rt.f80.fromAbi(a));
}
