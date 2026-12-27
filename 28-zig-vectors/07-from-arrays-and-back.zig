const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var samples = [_]f32{ 1, 2, 3, 4, 5, 6 };

    const front: @Vector(4, f32) = samples[0..4].*;
    const louder = front * @as(@Vector(4, f32), @splat(10));
    samples[0..4].* = louder;

    print("{any}\n", .{samples});

    const array: [4]f32 = louder;
    var sum: f32 = 0;
    for (array) |x| sum += x;
    print("{d}\n", .{sum});
}
