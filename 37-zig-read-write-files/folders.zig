const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const cwd = std.Io.Dir.cwd();

    try cwd.createDirPath(io, "photos/2026/may");
    try cwd.writeFile(io, .{ .sub_path = "photos/index.txt", .data = "3 albums" });
    try cwd.writeFile(io, .{ .sub_path = "photos/2026/may/cat.txt", .data = "meow" });

    var photos = try cwd.openDir(io, "photos", .{ .iterate = true });
    defer photos.close(io);

    var entries = photos.iterate();
    while (try entries.next(io)) |entry| {
        std.debug.print("{t}: {s}\n", .{ entry.kind, entry.name });
    }

    var walker = try photos.walk(init.gpa);
    defer walker.deinit();
    while (try walker.next(io)) |entry| {
        if (entry.kind == .file) std.debug.print("found {s}\n", .{entry.path});
    }

    try cwd.deleteTree(io, "photos");
}
