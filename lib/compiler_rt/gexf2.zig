const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const comparef = @import("./comparef.zig");

comptime {
    symbol(&__gexf2, "__gexf2");
    symbol(&__gtxf2, "__gtxf2");
}

fn __gexf2(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi) callconv(.c) i32 {
    return @intFromEnum(comparef.cmp_f80(comparef.GE, compiler_rt.f80.fromAbi(a), compiler_rt.f80.fromAbi(b)));
}

fn __gtxf2(a: compiler_rt.f80.Abi, b: compiler_rt.f80.Abi) callconv(.c) i32 {
    return __gexf2(a, b);
}
