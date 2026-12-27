const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var out: std.Io.Writer.Allocating = .init(init.gpa);
    defer out.deinit();

    try out.writer.writeAll("scores:");
    for ([_]u32{ 12, 7, 30 }) |score| {
        try out.writer.print(" {d}", .{score});
    }
    std.debug.print("{s}\n", .{out.written()});
}
