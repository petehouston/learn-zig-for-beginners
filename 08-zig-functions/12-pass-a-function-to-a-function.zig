const std = @import("std");
const print = std.debug.print;

fn isEven(n: u32) bool {
    return n % 2 == 0;
}

fn isLarge(n: u32) bool {
    return n >= 50;
}

fn count(numbers: []const u32, matches: *const fn (u32) bool) u32 {
    var total: u32 = 0;
    for (numbers) |n| {
        if (matches(n)) total += 1;
    }
    return total;
}

pub fn main() void {
    const numbers = [_]u32{ 12, 7, 80, 55, 4 };
    print("even {d}\n", .{count(&numbers, isEven)});
    print("large {d}\n", .{count(&numbers, isLarge)});
}
