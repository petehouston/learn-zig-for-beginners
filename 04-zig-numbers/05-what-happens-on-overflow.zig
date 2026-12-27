const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a: u8 = 250;
    const b: u8 = 10;

    print("wrap around   {d}\n", .{a +% b});
    print("stay at max   {d}\n", .{a +| b});

    const sum, const overflowed = @addWithOverflow(a, b);
    print("sum {d}, overflow bit {d}\n", .{ sum, overflowed });

    if (std.math.add(u8, a, b)) |value| {
        print("fits: {d}\n", .{value});
    } else |err| {
        print("failed with {t}\n", .{err});
    }

    const wide = @as(u16, a) + b;
    print("in a wider type {d}\n", .{wide});
}
