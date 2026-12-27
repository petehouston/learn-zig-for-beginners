const std = @import("std");

fn bit(position: u32) u32 {
    return @as(u32, 1) << @intCast(position);
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ bit(0), bit(10) });
}
