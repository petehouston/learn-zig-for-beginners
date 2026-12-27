const std = @import("std");
const print = std.debug.print;

const Book = struct {
    title: []const u8,
    pages: u32,
    lent: bool,
};

pub fn main() void {
    var book: Book = .{
        .title = "The Sea",
        .pages = 264,
        .lent = false,
    };

    book.lent = true;
    print("{s}, {d} pages, lent: {}\n", .{ book.title, book.pages, book.lent });
}
