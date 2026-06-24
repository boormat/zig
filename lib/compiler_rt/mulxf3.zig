const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const mulf3 = @import("./mulf3.zig").mulf3;

comptime {
    symbol(&__mulxf3, "__mulxf3");
}

pub fn __mulxf3(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(mulf3(f80, compiler_rt.f80.fromAbi(a), compiler_rt.f80.fromAbi(b)));
}
