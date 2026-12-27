const std = @import("std");
const shapes = @import("shapes.zig");

pub fn main() void {
    std.debug.print("{d:.2}\n", .{shapes.circle.area(2)});
    std.debug.print("{d:.2}\n", .{shapes.rectangle.area(2, 3)});
}
