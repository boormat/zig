const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const mulc3 = @import("./mulc3.zig").mulc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__mulhc3, "__mulhc3");
    }
}

pub fn __mulhc3(a: f16, b: f16, c: f16, d: f16) callconv(.c) compiler_rt.Complex(f16) {
    const real, const imag = mulc3(f16, a, b, c, d);
    return .{ .real = real, .imag = imag };
}
