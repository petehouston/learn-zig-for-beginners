const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var i: u32 = 0;
    while (i <= 20) : (i += 5) {
        print("{d} ", .{i});
    }
    print("\n", .{});

    var n: u32 = 5;
    while (n > 0) : (n -= 1) {
        print("{d} ", .{n});
    }
    print("liftoff\n", .{});

    var low: u32 = 0;
    var high: u32 = 9;
    while (low < high) : ({
        low += 1;
        high -= 1;
    }) {
        print("{d}-{d} ", .{ low, high });
    }
    print("\n", .{});
}
