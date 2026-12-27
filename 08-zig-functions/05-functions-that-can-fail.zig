const std = @import("std");
const print = std.debug.print;

fn average(numbers: []const f64) !f64 {
    if (numbers.len == 0) return error.EmptyList;
    var sum: f64 = 0;
    for (numbers) |n| sum += n;
    return sum / @as(f64, @floatFromInt(numbers.len));
}

fn firstNegative(numbers: []const f64) ?f64 {
    for (numbers) |n| {
        if (n < 0) return n;
    }
    return null;
}

pub fn main() !void {
    const numbers = [_]f64{ 2.5, -1, 4.5 };
    print("average {d}\n", .{try average(&numbers)});
    print("negative {?d}\n", .{firstNegative(&numbers)});

    _ = average(&.{}) catch |err| {
        print("failed: {t}\n", .{err});
        return;
    };
}
