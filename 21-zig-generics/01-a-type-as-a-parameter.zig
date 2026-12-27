const std = @import("std");
const print = std.debug.print;

fn clamp(comptime T: type, value: T, low: T, high: T) T {
    if (value < low) return low;
    if (value > high) return high;
    return value;
}

pub fn main() void {
    print("{d}\n", .{clamp(i32, -20, 0, 100)});
    print("{d}\n", .{clamp(f64, 0.75, 0, 1)});
    print("{d}\n", .{clamp(u8, 250, 10, 200)});
}
