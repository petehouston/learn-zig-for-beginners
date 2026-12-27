const std = @import("std");

fn area(width: u32, height: u32) u32 {
    return width * height;
}

fn describe(width: f32) void {
    std.debug.print("{d}\n", .{area(width, 4)});
}

pub fn main() void {
    describe(2.5);
}
