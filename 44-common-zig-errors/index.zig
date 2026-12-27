const std = @import("std");

pub fn main() void {
    const days = [_][]const u8{ "Mon", "Tue", "Wed" };
    var i: usize = 0;
    while (i <= days.len) : (i += 1) {
        std.debug.print("{s}\n", .{days[i]});
    }
}
