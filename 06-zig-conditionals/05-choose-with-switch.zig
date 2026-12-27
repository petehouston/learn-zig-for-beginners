const std = @import("std");
const print = std.debug.print;

fn dayName(day: u8) []const u8 {
    return switch (day) {
        1 => "Monday",
        2 => "Tuesday",
        3 => "Wednesday",
        4 => "Thursday",
        5 => "Friday",
        6, 7 => "weekend",
        else => "no such day",
    };
}

pub fn main() void {
    print("{s}\n", .{dayName(3)});
    print("{s}\n", .{dayName(7)});
    print("{s}\n", .{dayName(12)});
}
