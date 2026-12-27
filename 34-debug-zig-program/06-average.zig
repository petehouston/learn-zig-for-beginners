const std = @import("std");

fn average(numbers: []const u32) u32 {
    var sum: u32 = 0;
    for (numbers) |n| {
        sum += n;
    }
    return sum / @as(u32, @intCast(numbers.len));
}

pub fn main() void {
    const grades = [_]u32{ 2, 4, 9 };
    std.debug.print("{d}\n", .{average(&grades)});
}
