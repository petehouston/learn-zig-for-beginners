const std = @import("std");

pub fn main() void {
    const weekday = 6;
    const fee = blk: {
        if (weekday >= 6) break :blk 15;
        break :blk 9;
    };
    std.debug.print("delivery costs {d}\n", .{fee});
}
