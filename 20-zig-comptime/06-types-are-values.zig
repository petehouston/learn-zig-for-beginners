const std = @import("std");
const print = std.debug.print;

fn largest(comptime T: type, items: []const T) T {
    var result = items[0];
    for (items[1..]) |item| {
        if (item > result) result = item;
    }
    return result;
}

pub fn main() void {
    print("{d}\n", .{largest(u8, &.{ 4, 90, 7 })});
    print("{d}\n", .{largest(f64, &.{ -2.5, -0.5 })});
}
