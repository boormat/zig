const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const mulc3 = @import("./mulc3.zig").mulc3;

comptime {
    if (@import("builtin").zig_backend != .stage2_c) {
        symbol(&__mulxc3, "__mulxc3");
    }
}

pub fn __mulxc3(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi, c: compiler_rt.f80.Abi, d: compiler_rt.f80.Abi) callconv(.c) compiler_rt.Complex(compiler_rt.f80.Abi) {
    const real, const imag = mulc3(f80, compiler_rt.f80.fromAbi(a), compiler_rt.f80.fromAbi(b), compiler_rt.f80.fromAbi(c), compiler_rt.f80.fromAbi(d));
    return .{ .real = compiler_rt.f80.toAbi(real), .imag = compiler_rt.f80.toAbi(imag) };
}
