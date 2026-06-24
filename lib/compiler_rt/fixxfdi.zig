const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const intFromFloat = @import("./int_from_float.zig").intFromFloat;

comptime {
    symbol(&__fixxfdi, "__fixxfdi");
}

fn __fixxfdi(a: compiler_rt.f80.Abi) callconv(.c) i64 {
    return intFromFloat(i64, compiler_rt.f80.fromAbi(a));
}
