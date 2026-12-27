const std = @import("std");

const Vec = @Vector(4, f32);

pub fn main() void {
    const celsius: Vec = .{ -40, 0, 20, 100 };
    const fahrenheit = celsius * @as(Vec, @splat(1.8)) + @as(Vec, @splat(32));
    std.debug.print("{any}\n", .{fahrenheit});
}
