const trunc_f80 = @import("./truncf.zig").trunc_f80;
const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;

comptime {
    symbol(&__truncxfsf2, "__truncxfsf2");
}

fn __truncxfsf2(a: compiler_rt.f80.Abi) callconv(.c) f32 {
    return trunc_f80(f32, compiler_rt.f80.fromAbi(a));
}
