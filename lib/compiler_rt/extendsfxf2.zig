const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const extend_f80 = @import("./extendf.zig").extend_f80;

comptime {
    symbol(&__extendsfxf2, "__extendsfxf2");
}

fn __extendsfxf2(a: f32) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(extend_f80(f32, @as(u32, @bitCast(a))));
}
