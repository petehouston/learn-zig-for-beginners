const std = @import("std");
const print = std.debug.print;

fn printTwice(value: anytype) void {
    print("{any} {any}\n", .{ value, value });
}

fn lengthOf(items: anytype) usize {
    return items.len;
}

pub fn main() void {
    printTwice(@as(u8, 7));
    printTwice(true);

    print("{d}\n", .{lengthOf("hello")});
    print("{d}\n", .{lengthOf([_]u32{ 1, 2, 3 })});
    print("{d}\n", .{lengthOf(.{ 1, "two", 3.0, true })});
}
