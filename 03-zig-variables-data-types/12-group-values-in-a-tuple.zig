const std = @import("std");
const print = std.debug.print;

fn minMax(numbers: []const i32) struct { i32, i32 } {
    var low = numbers[0];
    var high = numbers[0];
    for (numbers) |n| {
        low = @min(low, n);
        high = @max(high, n);
    }
    return .{ low, high };
}

pub fn main() void {
    const place = .{ "Oslo", 59.9, true };
    print("{s} {d} {}\n", .{ place[0], place[1], place[2] });
    print("{d} values\n", .{place.len});

    const result = minMax(&.{ 4, -2, 9, 3 });
    print("{d} to {d}\n", .{ result[0], result[1] });
}
