const std = @import("std");

pub fn main() void {
    const total: u32 = 10;
    if (total > 5) {
        const total: u32 = 20;
        std.debug.print("{d}\n", .{total});
    }
}
