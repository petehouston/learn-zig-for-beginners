const std = @import("std");

const Book = struct { id: u32, title: []const u8, year: u16 };

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();

    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    var body: std.Io.Writer.Allocating = .init(arena);
    const result = try client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:8080/books" },
        .response_writer = &body.writer,
    });
    if (result.status != .ok) return error.UnexpectedStatus;

    const books = try std.json.parseFromSliceLeaky([]const Book, arena, body.written(), .{
        .ignore_unknown_fields = true,
    });
    for (books) |book| std.debug.print("{d}  {s}\n", .{ book.year, book.title });
}
