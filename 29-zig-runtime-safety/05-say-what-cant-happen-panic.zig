const std = @import("std");

fn quarter(month: u8) u8 {
    return switch (month) {
        1...3 => 1,
        4...6 => 2,
        7...9 => 3,
        10...12 => 4,
        else => unreachable,
    };
}

pub fn main() void {
    std.debug.print("{d}\n", .{quarter(11)});
    std.debug.print("{d}\n", .{quarter(13)});
}
