const std = @import("std");

const Rect = struct { x: i32, y: i32, width: i32, height: i32 };

fn contains(rect: Rect, x: i32, y: i32) bool {
    const right = rect.x + rect.width;
    const bottom = rect.y + rect.height;
    return x >= rect.x and x < right and y >= rect.y and y < bottom;
}

pub fn main() void {
    const window: Rect = .{ .x = 10, .y = 10, .width = 80, .height = 40 };
    std.debug.print("{} {}\n", .{ contains(window, 20, 20), contains(window, 90, 20) });
}
