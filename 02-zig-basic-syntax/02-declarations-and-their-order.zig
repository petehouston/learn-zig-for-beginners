const std = @import("std");
const print = std.debug.print;
const max_seats = 40;

pub fn main() void {
    print("{d} seats\n", .{max_seats});
}
