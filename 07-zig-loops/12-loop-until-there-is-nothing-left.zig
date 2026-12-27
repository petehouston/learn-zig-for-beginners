const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var words = std.mem.tokenizeScalar(u8, "one  two three", ' ');
    while (words.next()) |word| {
        print("[{s}]", .{word});
    }
    print("\n", .{});
}
