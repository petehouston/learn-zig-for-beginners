const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const items: u32 = 7;
    const boxes: u32 = 2;

    const exact = @as(f64, @floatFromInt(items)) / @as(f64, @floatFromInt(boxes));
    print("{d}\n", .{exact});

    const down: u32 = @intFromFloat(exact);
    const near: u32 = @round(exact);
    const up: u32 = @ceil(exact);
    print("{d} {d} {d}\n", .{ down, near, up });

    const big: f64 = 0.1;
    const short: f32 = @floatCast(big);
    print("{d}\n", .{@as(f64, short)});
}
