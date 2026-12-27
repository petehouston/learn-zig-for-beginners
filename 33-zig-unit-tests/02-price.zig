const std = @import("std");

fn withDiscount(price: u32, percent: u32) u32 {
    return price - percent;
}

test "ten percent off" {
    try std.testing.expectEqual(180, withDiscount(200, 10));
}
