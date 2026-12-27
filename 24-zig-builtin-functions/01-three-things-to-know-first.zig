const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const total: u32 = 300;

    const a: u16 = @intCast(total);
    const b = @as(u16, @intCast(total));
    print("{d} {d}\n", .{ a, b });
}
