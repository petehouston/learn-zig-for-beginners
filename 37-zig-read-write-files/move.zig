const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();

    try dir.writeFile(io, .{ .sub_path = "draft.txt", .data = "Dear reader" });
    try dir.copyFile("draft.txt", dir, "backup.txt", io, .{});
    try dir.rename("draft.txt", dir, "final.txt", io);

    const info = try dir.statFile(io, "final.txt", .{});
    std.debug.print("{t} with {d} bytes\n", .{ info.kind, info.size });

    try dir.deleteFile(io, "backup.txt");
    try dir.deleteFile(io, "final.txt");
}
