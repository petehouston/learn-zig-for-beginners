const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var client: std.http.Client = .{ .allocator = init.gpa, .io = io };
    defer client.deinit();

    const file = try std.Io.Dir.cwd().createFile(io, "books.json", .{});
    defer file.close(io);
    var buffer: [16 * 1024]u8 = undefined;
    var file_writer = file.writer(io, &buffer);

    const result = try client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:8080/books" },
        .response_writer = &file_writer.interface,
    });
    try file_writer.interface.flush();
    std.debug.print("{t}, {d} bytes saved\n", .{ result.status, try file.length(io) });
}
