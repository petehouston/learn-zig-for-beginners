const std = @import("std");

pub fn main() void {
    const a: u8 = 200;
    const b: u8 = 100;
    const average: u8 = @intCast((@as(u16, a) + b) / 2);
    std.debug.print("{d}\n", .{average});
}
