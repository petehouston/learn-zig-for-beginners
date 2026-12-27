const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    for (0..5) |i| print("{d} ", .{i});
    print("\n", .{});

    for (3..7) |i| print("{d} ", .{i});
    print("\n", .{});

    for (0..3) |_| print("again ", .{});
    print("\n", .{});
}
