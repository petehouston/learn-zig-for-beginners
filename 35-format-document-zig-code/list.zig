const std = @import("std");

const Point = struct { x: i32, y: i32 };

const corners = [_]Point{
    .{ .x = 0, .y = 0 },
    .{ .x = 8, .y = 0 },
    .{ .x = 8, .y = 5 },
};

const table = [_]u8{
    1,  2,  3,
    10, 20, 30,
};

fn draw(
    points: []const Point,
    color: u32,
    filled: bool,
) void {
    std.debug.print("{d} {x} {}\n", .{ points.len, color, filled });
}

pub fn main() void {
    draw(&corners, 0xff8800, true);
    std.debug.print("{d}\n", .{table.len});
}
