const std = @import("std");
const print = std.debug.print;

fn indexOf(list: []const u32, wanted: u32) ?usize {
    return for (list, 0..) |item, i| {
        if (item == wanted) break i;
    } else null;
}

fn isPrime(n: u32) bool {
    if (n < 2) return false;
    var divisor: u32 = 2;
    return while (divisor * divisor <= n) : (divisor += 1) {
        if (n % divisor == 0) break false;
    } else true;
}

pub fn main() void {
    const ids = [_]u32{ 40, 12, 77 };
    print("{?d}\n", .{indexOf(&ids, 77)});
    print("{?d}\n", .{indexOf(&ids, 99)});

    for (1..30) |n| {
        if (isPrime(@intCast(n))) print("{d} ", .{n});
    }
    print("\n", .{});
}
