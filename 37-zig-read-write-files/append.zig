const std = @import("std");

fn appendLine(io: std.Io, dir: std.Io.Dir, path: []const u8, line: []const u8) !void {
    const file = try dir.createFile(io, path, .{ .truncate = false });
    defer file.close(io);

    var buffer: [1024]u8 = undefined;
    var file_writer = file.writer(io, &buffer);
    try file_writer.seekTo(try file.length(io));

    try file_writer.interface.print("{s}\n", .{line});
    try file_writer.interface.flush();
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();

    try appendLine(io, dir, "visits.log", "first visit");
    try appendLine(io, dir, "visits.log", "second visit");

    var content: [256]u8 = undefined;
    std.debug.print("{s}", .{try dir.readFile(io, "visits.log", &content)});
}
