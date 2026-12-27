const std = @import("std");
const geometry = @import("geometry");

pub fn main() void {
    std.debug.print("{d}\n", .{geometry.perimeter(4, 6)});
}
