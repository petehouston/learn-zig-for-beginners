const std = @import("std");

pub fn main() void {
    var number: u32 = undefined;
    _ = &number;
    std.debug.print("{d} {x}\n", .{ number, number });
}
