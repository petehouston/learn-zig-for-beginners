const std = @import("std");

fn dayName(number: usize) []const u8 {
    const names = [_][]const u8{ "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" };
    return names[number];
}

pub fn main() void {
    std.debug.print("{s}\n", .{dayName(2)});
    std.debug.print("{s}\n", .{dayName(7)});
}
