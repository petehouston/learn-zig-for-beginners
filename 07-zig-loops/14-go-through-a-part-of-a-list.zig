const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const days = [_]u32{ 3, 5, 4, 8, 6, 1, 2 };

    var pairs = std.mem.window(u32, &days, 3, 3);
    while (pairs.next()) |group| {
        var sum: u32 = 0;
        for (group) |n| sum += n;
        print("{any} = {d}\n", .{ group, sum });
    }
}
