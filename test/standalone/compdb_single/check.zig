pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    // const io = init.io;
    // const alloc = init.gpa;
    const args = try init.minimal.args.toSlice(arena);

    if (args.len != 3) return error.BadUsage;
    std.log.info("File: {s} {s}", .{ args[1], args[2] });

    // const expected_json_fp = args[1];
    // const actual_json_fp = args[2];
    // const actual_json_fh = try std.Io.Dir.cwd().openFile(io, actual_json_fp, .{});
    // defer actual_json_fh.close(io);
    // var rd_buffer: [4096]u8 = undefined;
    // var json_f_rdr = actual_json_fh.reader(io, &rd_buffer);
    // var json_reader: std.json.Reader = .init(alloc, &json_f_rdr.interface);
    // defer json_reader.deinit();

    // const parsed = try std.json.parseFromTokenSource(
    //     CompDbJson,
    //     alloc,
    //     &json_reader,
    //     .{ .ignore_unknown_fields = false },
    // );
    // defer parsed.deinit();

    // // Must specify every file you expect a compile_commands.json entry for
    // if (parsed.value.len != check_compdb.expected_files.len) {
    //     return step.fail(
    //         "Expected {d} file entries, but {s} contains {d}",
    //         .{ check_compdb.expected_files.len, src_path, parsed.value.len },
    //     );
    // }

    // // Holy nested for loops!

    // // Make sure expected files are in JSON
    // loop: for (check_compdb.expected_files) |expected| {
    //     for (parsed.value) |entry| {
    //         // The relative path is good enough, the entry format is absolute paths
    //         if (std.mem.find(u8, entry.file, expected.source_file_path)) |_| {
    //             // Make sure expected flags are in args
    //             loopf: for (expected.expected_flags) |flg| {
    //                 for (entry.arguments) |arg| {
    //                     if (std.mem.eql(u8, arg, flg)) {
    //                         continue :loopf;
    //                     }
    //                 }
    //                 return step.fail(
    //                     "Didn't find expected flag: {s} for source file: {s} in {s}",
    //                     .{ flg, expected.source_file_path, src_path },
    //                 );
    //             }

    //             // Make sure excluded flags are NOT in args
    //             for (expected.excluded_flags) |flg| {
    //                 for (entry.arguments) |arg| {
    //                     if (std.mem.eql(u8, arg, flg)) {
    //                         return step.fail(
    //                             "Found excluded flag: {s} for source file: {s} in {s}",
    //                             .{ flg, expected.source_file_path, src_path },
    //                         );
    //                     }
    //                 }
    //             }
    //             continue :loop;
    //         }
    //     }
    //     return step.fail(
    //         "Didn't find expected source file: {s} in {s}",
    //         .{ expected.source_file_path, src_path },
    //     );
    // }

    // // Make sure no excluded files exist in JSON
    // for (check_compdb.excluded_files) |excluded_fp| {
    //     for (parsed.value) |entry| {
    //         // The relative path is good enough, the entry format is absolute paths
    //         if (std.mem.find(u8, entry.file, excluded_fp)) |_| {
    //             return step.fail(
    //                 "Found excluded source file: {s} in {s}",
    //                 .{ excluded_fp, src_path },
    //             );
    //         }
    //     }
    // }
    // return 0;
}

pub const CompDbJsonEntry = struct {
    directory: []const u8,
    file: []const u8,
    output: []const u8,
    arguments: []const []const u8,
};
pub const CompDbJson = []const CompDbJsonEntry;

const std = @import("std");
