const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("{d} {d}\n", .{ @min(4, 9, 2), @max(4, 9, 2) });
    print("{d}\n", .{@abs(@as(i32, -15))});

    print("{d} {d}\n", .{ @divTrunc(-7, 2), @divFloor(-7, 2) });
    print("{d} {d}\n", .{ @rem(-7, 2), @mod(-7, 2) });
    print("{d}\n", .{@divExact(12, 4)});

    const x: f64 = 2.6;
    print("{d} {d} {d} {d}\n", .{ @floor(x), @ceil(x), @round(x), @trunc(x) });
    print("{d:.3} {d:.3}\n", .{ @sqrt(x), @sin(x) });
    print("{d:.3} {d:.3}\n", .{ @exp(x), @log2(x) });
}
