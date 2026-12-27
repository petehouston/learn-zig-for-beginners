const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const total: u64 = 180;
    const percent: u8 = @intCast(total);
    print("{d}\n", .{percent});

    const offset: i32 = 25;
    const index: usize = @intCast(offset);
    print("{d}\n", .{index});
}
