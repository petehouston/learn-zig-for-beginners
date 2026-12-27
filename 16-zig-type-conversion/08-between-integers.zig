const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const color: u24 = 0x3a7bd5;
    const red: u8 = @truncate(color >> 16);
    const green: u8 = @truncate(color >> 8);
    const blue: u8 = @truncate(color);
    print("{d} {d} {d}\n", .{ red, green, blue });

    const back = (@as(u24, red) << 16) | (@as(u24, green) << 8) | blue;
    print("{x}\n", .{back});
}
