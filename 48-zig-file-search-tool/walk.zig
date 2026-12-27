const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const cwd = std.Io.Dir.cwd();

    try cwd.createDirPath(io, "demo/src");
    try cwd.createDirPath(io, "demo/.git");
    try cwd.writeFile(io, .{ .sub_path = "demo/src/a.txt", .data = "first\n" });
    try cwd.writeFile(io, .{ .sub_path = "demo/.git/config", .data = "secret\n" });

    var dir = try cwd.openDir(io, "demo", .{ .iterate = true });
    defer dir.close(io);

    var walker = try dir.walkSelectively(init.gpa);
    defer walker.deinit();

    while (try walker.next(io)) |entry| {
        switch (entry.kind) {
            .directory => if (entry.basename[0] != '.') try walker.enter(io, entry),
            .file => std.debug.print("{s}\n", .{entry.path}),
            else => {},
        }
    }
}
