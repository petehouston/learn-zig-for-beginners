const std = @import("std");

pub fn main() void {
    const name: []const u8 = "Mia";
    std.debug.print("{}\n", .{name});
}
