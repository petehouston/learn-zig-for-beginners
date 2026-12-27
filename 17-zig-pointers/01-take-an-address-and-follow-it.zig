const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var score: u32 = 10;
    const pointer: *u32 = &score;

    pointer.* = 25;
    pointer.* += 1;

    print("{d}\n", .{score});
    print("{d}\n", .{pointer.*});
}
