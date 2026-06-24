const intFromFloat = @import("./int_from_float.zig").intFromFloat;
const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;

comptime {
    symbol(&__fixunsxfdi, "__fixunsxfdi");
}

fn __fixunsxfdi(a: compiler_rt.f80.Abi) callconv(.c) u64 {
    return intFromFloat(u64, compiler_rt.f80.fromAbi(a));
}
