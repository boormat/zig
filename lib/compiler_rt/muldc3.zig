const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const mulc3 = @import("./mulc3.zig").mulc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__muldc3, "__muldc3");
    }
}

pub fn __muldc3(a: f64, b: f64, c: f64, d: f64) callconv(.c) compiler_rt.Complex(f64) {
    const real, const imag = mulc3(f64, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
