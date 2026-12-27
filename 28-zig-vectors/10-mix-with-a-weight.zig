const std = @import("std");

const Pixels = @Vector(8, u8);
const Wide = @Vector(8, u16);

fn blend(a: Pixels, b: Pixels) Pixels {
    const sum = @as(Wide, a) + @as(Wide, b);
    return @intCast(sum / @as(Wide, @splat(2)));
}

pub fn main() void {
    const day: Pixels = .{ 200, 210, 220, 230, 240, 250, 255, 0 };
    const night: Pixels = .{ 10, 20, 30, 40, 50, 60, 255, 100 };
    std.debug.print("{any}\n", .{blend(day, night)});
}
