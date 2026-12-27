const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const cwd = std.Io.Dir.cwd();

    {
        const file = try cwd.createFile(io, "notes.txt", .{});
        defer file.close(io);

        var buffer: [256]u8 = undefined;
        var writer = file.writer(io, &buffer);
        try writer.interface.print("milk\nbread\n", .{});
        try writer.interface.flush();
    }

    var buffer: [256]u8 = undefined;
    const text = try cwd.readFile(io, "notes.txt", &buffer);
    std.debug.print("{s}", .{text});
}
