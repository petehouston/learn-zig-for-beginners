const std = @import("std");
const print = std.debug.print;

fn sum(numbers: []const u32) u32 {
    var total: u32 = 0;
    for (numbers) |n| total += n;
    return total;
}

pub fn main() void {
    const small = [_]u32{ 1, 2, 3 };
    const large: [100]u32 = @splat(5);

    print("{d}\n", .{sum(&small)});
    print("{d}\n", .{sum(&large)});
    print("{d}\n", .{sum(large[0..10])});
    print("{d}\n", .{sum(&.{ 4, 4 })});
    print("{d}\n", .{sum(&.{})});
}
