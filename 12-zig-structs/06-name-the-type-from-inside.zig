const std = @import("std");

const Point = struct {
    x: f64,
    y: f64,

    const Self = @This();
    const origin: Self = .{ .x = 0, .y = 0 };

    fn distance(a: Self, b: Self) f64 {
        return std.math.hypot(a.x - b.x, a.y - b.y);
    }
};

pub fn main() void {
    const p: Point = .{ .x = 3, .y = 4 };
    std.debug.print("{d}\n", .{p.distance(.origin)});
}
