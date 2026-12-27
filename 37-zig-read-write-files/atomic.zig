const std = @import("std");

fn save(io: std.Io, dir: std.Io.Dir, path: []const u8, data: []const u8) !void {
    var buffer: [4096]u8 = undefined;
    var atomic = try dir.createFileAtomic(io, path, .{ .replace = true });
    defer atomic.deinit(io);

    var file_writer = atomic.file.writer(io, &buffer);
    try file_writer.interface.writeAll(data);
    try file_writer.interface.flush();
    try atomic.replace(io);
}

pub fn main(init: std.process.Init) !void {
    const dir = std.Io.Dir.cwd();
    try save(init.io, dir, "notes.txt", "version 1\n");
    try save(init.io, dir, "notes.txt", "version 2\n");

    var content: [64]u8 = undefined;
    std.debug.print("{s}", .{try dir.readFile(init.io, "notes.txt", &content)});
}
