const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const divc3 = @import("./divc3.zig").divc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__divxc3, "__divxc3");
    }
}

pub fn __divxc3(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi, c: compiler_rt.f80.Abi, d: compiler_rt.f80.Abi) callconv(.c) compiler_rt.Complex(compiler_rt.f80.Abi) {
    const real, const imag = divc3(f80, compiler_rt.f80.fromAbi(a), compiler_rt.f80.fromAbi(b), compiler_rt.f80.fromAbi(c), compiler_rt.f80.fromAbi(d));
    return .{ .real = compiler_rt.f80.toAbi(real), .imag = compiler_rt.f80.toAbi(imag) };
}
