const std = @import("std");
const math = @import("math.zig");

pub fn main() void {
    std.debug.print("{d}\n", .{math.square(12)});
}
