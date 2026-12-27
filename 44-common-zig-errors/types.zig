const std = @import("std");

fn half(value: u8) u8 {
    return value / 2;
}

pub fn main() void {
    var total: u32 = 50;
    total += 10;
    std.debug.print("{d}\n", .{half(total)});
}
