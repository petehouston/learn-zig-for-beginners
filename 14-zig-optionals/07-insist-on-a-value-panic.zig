const std = @import("std");

pub fn main() void {
    const colors = [_][]const u8{ "red", "blue" };
    const at = std.mem.findScalar(u8, colors[0], 'e').?;
    std.debug.print("{d}\n", .{at});

    const missing = std.mem.findScalar(u8, colors[0], 'x').?;
    std.debug.print("{d}\n", .{missing});
}
