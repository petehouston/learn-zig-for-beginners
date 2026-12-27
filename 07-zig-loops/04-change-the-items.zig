const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var prices = [_]u32{ 1000, 250, 480 };

    for (&prices) |*price| {
        price.* -= price.* / 10;
    }
    print("{any}\n", .{prices});
}
