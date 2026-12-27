const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const seats: u32 = 48;
    var sold: u32 = 0;

    sold = 12;
    sold += 5;

    print("{d} of {d} sold\n", .{ sold, seats });
}
