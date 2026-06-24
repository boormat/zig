const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const mulc3 = @import("./mulc3.zig").mulc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__mulsc3, "__mulsc3");
    }
}

pub fn __mulsc3(a: f32, b: f32, c: f32, d: f32) callconv(.c) compiler_rt.Complex(f32) {
    const real, const imag = mulc3(f32, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
