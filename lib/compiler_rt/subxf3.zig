const std = @import("std");
const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const addf3 = @import("./addf3.zig").addf3;

comptime {
    symbol(&__subxf3, "__subxf3");
}

fn __subxf3(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(addf3(f80, compiler_rt.f80.fromAbi(a), compiler_rt.fneg(compiler_rt.f80.fromAbi(b))));
}
