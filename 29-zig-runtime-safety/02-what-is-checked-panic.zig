const std = @import("std");

pub fn main() void {
    const deposits = [_]u8{ 100, 90, 80 };
    var total: u8 = 0;
    for (deposits) |deposit| {
        total += deposit;
        std.debug.print("{d}\n", .{total});
    }
}
