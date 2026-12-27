const std = @import("std");

pub fn main() void {
    var name = "Mia";
    std.debug.print("{s}\n", .{name});
}
