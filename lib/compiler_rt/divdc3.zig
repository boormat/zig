const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const divc3 = @import("./divc3.zig").divc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__divdc3, "__divdc3");
    }
}

pub fn __divdc3(a: f64, b: f64, c: f64, d: f64) callconv(.c) compiler_rt.Complex(f64) {
    const real, const imag = divc3(f64, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
