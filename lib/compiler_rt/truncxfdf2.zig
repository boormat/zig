const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const trunc_f80 = @import("./truncf.zig").trunc_f80;

comptime {
    symbol(&__truncxfdf2, "__truncxfdf2");
}

fn __truncxfdf2(a: compiler_rt.f80.Abi) callconv(.c) f64 {
    return trunc_f80(f64, compiler_rt.f80.fromAbi(a));
}
