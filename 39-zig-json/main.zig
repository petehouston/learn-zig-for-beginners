const std = @import("std");

const Book = struct {
    title: []const u8,
    year: u16,
    tags: []const []const u8,
};

pub fn main(init: std.process.Init) !void {
    const text =
        \\{
        \\  "title": "Emma",
        \\  "year": 1815,
        \\  "tags": ["novel", "classic"]
        \\}
    ;

    const parsed = try std.json.parseFromSlice(Book, init.gpa, text, .{});
    defer parsed.deinit();

    const book = parsed.value;
    std.debug.print("{s} ({d})\n", .{ book.title, book.year });
    for (book.tags) |tag| std.debug.print("- {s}\n", .{tag});
}
