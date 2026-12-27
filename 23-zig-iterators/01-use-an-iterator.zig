const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var words = std.mem.tokenizeScalar(u8, "the rain in spain", ' ');

    while (words.next()) |word| {
        print("{s} ({d})\n", .{ word, word.len });
    }
}
