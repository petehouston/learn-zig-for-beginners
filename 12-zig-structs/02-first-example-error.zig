const Book = struct { title: []const u8, pages: u32 };

pub fn main() void {
    const book: Book = .{ .title = "The Sea" };
    _ = book;
}
