const std = @import("std");

fn volume(a: u32, b: u32, c: u32) u32 {
    return a * b * c;
}

pub fn main() void {
    const size = .{ 2, 3, 4 };
    std.debug.print("{d}\n", .{@call(.auto, volume, size)});
}
