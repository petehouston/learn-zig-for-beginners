const std = @import("std");

pub fn main() void {
    var total: u64 = 180;
    total *= 2;
    const percent: u8 = @intCast(total);
    std.debug.print("{d}\n", .{percent});
}
