const std = @import("std");

fn withDiscount(price: u32, percent: u32) u32 {
    return price - price * percent / 100;
}

test "ten percent off" {
    try std.testing.expectEqual(90, withDiscount(100, 10));
}

test "no discount" {
    try std.testing.expectEqual(100, withDiscount(100, 0));
}
