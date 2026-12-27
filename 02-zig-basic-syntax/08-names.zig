const std = @import("std");

pub fn main() void {
    const @"error" = 404;
    const @"unit price" = 25;
    std.debug.print("{d} {d}\n", .{ @"error", @"unit price" });
}
