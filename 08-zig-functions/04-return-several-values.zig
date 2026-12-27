const std = @import("std");
const print = std.debug.print;

const Range = struct { low: i32, high: i32 };

fn findRange(numbers: []const i32) Range {
    var range: Range = .{ .low = numbers[0], .high = numbers[0] };
    for (numbers[1..]) |n| {
        range.low = @min(range.low, n);
        range.high = @max(range.high, n);
    }
    return range;
}

fn divide(a: u32, b: u32) struct { u32, u32 } {
    return .{ a / b, a % b };
}

pub fn main() void {
    const temps = [_]i32{ 14, 9, 22, 17 };
    const range = findRange(&temps);
    print("from {d} to {d}\n", .{ range.low, range.high });

    const whole, const rest = divide(23, 5);
    print("{d} rest {d}\n", .{ whole, rest });
}
