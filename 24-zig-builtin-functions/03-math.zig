const std = @import("std");

pub fn main() void {
    const sum, const overflow = @addWithOverflow(@as(u8, 200), 100);
    std.debug.print("{d} {d}\n", .{ sum, overflow });

    const product, const carry = @mulWithOverflow(@as(u8, 20), 5);
    std.debug.print("{d} {d}\n", .{ product, carry });
}
