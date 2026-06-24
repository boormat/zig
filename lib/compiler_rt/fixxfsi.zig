const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const intFromFloat = @import("./int_from_float.zig").intFromFloat;

comptime {
    symbol(&__fixxfsi, "__fixxfsi");
}

fn __fixxfsi(a: compiler_rt.f80.Abi) callconv(.c) i32 {
    return intFromFloat(i32, compiler_rt.f80.fromAbi(a));
}
