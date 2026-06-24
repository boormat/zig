const compiler_rt = @import("../compiler_rt.zig");
const symbol = compiler_rt.symbol;
const extend_f80 = @import("./extendf.zig").extend_f80;

comptime {
    symbol(&__extendhfxf2, "__extendhfxf2");
}

fn __extendhfxf2(a: compiler_rt.f16.Abi(f80)) callconv(.c) compiler_rt.f80.Abi {
    return compiler_rt.f80.toAbi(extend_f80(f16, @as(u16, @bitCast(a))));
}
