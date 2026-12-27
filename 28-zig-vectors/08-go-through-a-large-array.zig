const std = @import("std");

fn sum(numbers: []const f32) f32 {
    const lanes = std.simd.suggestVectorLength(f32) orelse 4;
    const Vec = @Vector(lanes, f32);

    var totals: Vec = @splat(0);
    var i: usize = 0;
    while (i + lanes <= numbers.len) : (i += lanes) {
        const group: Vec = numbers[i..][0..lanes].*;
        totals += group;
    }

    var total = @reduce(.Add, totals);
    for (numbers[i..]) |n| total += n;
    return total;
}

pub fn main() void {
    var numbers: [1003]f32 = undefined;
    for (&numbers, 0..) |*n, k| n.* = @floatFromInt(k % 5);
    std.debug.print("{d}\n", .{sum(&numbers)});
}
