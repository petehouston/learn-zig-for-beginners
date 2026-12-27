const std = @import("std");

const help =
    \\Usage: backup [folder]
    \\
    \\  -v   show each file
    \\  -n   only print "what would happen"
;

pub fn main() void {
    std.debug.print("{s}\n", .{help});
}
