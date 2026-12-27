const std = @import("std");

pub fn main() void {
    const levels = [_]i32{ 12, 40, 7, 40, 23 };
    const position = for (levels, 0..) |level, i| {
        if (level < 10) break i;
    } else null;
    std.debug.print("{?d}\n", .{position});
}
