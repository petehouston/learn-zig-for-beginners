const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var lives: ?u32 = 3;
    if (lives) |*count| {
        count.* -= 1;
    }
    print("{?d}\n", .{lives});

    lives = null;
    if (lives) |*count| count.* += 1;
    print("{?d}\n", .{lives});
}
