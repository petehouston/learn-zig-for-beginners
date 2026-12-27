const std = @import("std");

pub fn main() void {
    var level: u8 = 250;
    for (0..10) |_| {
        level += 1;
    }
    std.debug.print("{d}\n", .{level});
}
