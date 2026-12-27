const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a: u8 = 10;
    const b: u32 = 5000;
    const sum = a + b;
    print("{s} {d}\n", .{ @typeName(@TypeOf(sum)), sum });

    var open = true;
    _ = &open;
    const seats = if (open) b else null;
    print("{s}\n", .{@typeName(@TypeOf(seats))});

    print("{s}\n", .{@typeName(@TypeOf(a, @as(i32, 1)))});
}
