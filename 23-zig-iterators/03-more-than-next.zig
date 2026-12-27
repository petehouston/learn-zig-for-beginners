const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var it = std.mem.tokenizeScalar(u8, "one two three", ' ');

    print("{?s}\n", .{it.peek()});
    print("{?s}\n", .{it.next()});
    print("rest: {s}\n", .{it.rest()});

    it.reset();
    print("{?s}\n", .{it.next()});

    var back = std.mem.reverseIterator(@as([]const u32, &.{ 1, 2, 3 }));
    while (back.next()) |n| print("{d} ", .{n});
    print("\n", .{});
}
