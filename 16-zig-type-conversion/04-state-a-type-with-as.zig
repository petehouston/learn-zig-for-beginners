const std = @import("std");

pub fn main() void {
    const bits = @as(u32, 1) << 20;
    const ratio = @as(f64, 1) / 3;
    std.debug.print("{d} {d:.4}\n", .{ bits, ratio });
}
