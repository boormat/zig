const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const divc3 = @import("./divc3.zig").divc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__divsc3, "__divsc3");
    }
}

pub fn __divsc3(a: f32, b: f32, c: f32, d: f32) callconv(.c) compiler_rt.Complex(f32) {
    const real, const imag = divc3(f32, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
