const std = @import("std");

fn dot(a: @Vector(3, f32), b: @Vector(3, f32)) f32 {
    return @reduce(.Add, a * b);
}

pub fn main() void {
    const wind: @Vector(3, f32) = .{ 1, 2, 2 };
    const length = @sqrt(dot(wind, wind));
    std.debug.print("{d} {d}\n", .{ dot(wind, .{ 0, 1, 0 }), length });
}
