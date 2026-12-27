const std = @import("std");

pub fn main() void {
    const width = 80;
    const height = 25;
    std.debug.print("{d}\n", .{width});
}
