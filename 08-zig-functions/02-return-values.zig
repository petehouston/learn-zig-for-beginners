const std = @import("std");
const print = std.debug.print;

fn printStars(count: u32) void {
    if (count == 0) return;
    for (0..count) |_| print("*", .{});
    print("\n", .{});
}

pub fn main() void {
    printStars(0);
    printStars(5);
}
