const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const divc3 = @import("./divc3.zig").divc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        if (compiler_rt.want_ppc_abi)
            symbol(&__divtc3, "__divkc3");
        symbol(&__divtc3, "__divtc3");
    }
}

pub fn __divtc3(a: f128, b: f128, c: f128, d: f128) callconv(.c) compiler_rt.Complex(f128) {
    const real, const imag = divc3(f128, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
