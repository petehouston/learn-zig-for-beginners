const std = @import("std");
const print = std.debug.print;

fn total(price: u32, count: u32) !u32 {
    return std.math.mul(u32, price, count);
}

pub fn main() void {
    print("{!d}\n", .{total(250, 4)});
    print("{!d}\n", .{total(3_000_000, 5_000)});

    const result = @addWithOverflow(@as(u8, 250), 10);
    print("value {d}, overflow {d}\n", .{ result[0], result[1] });
}
