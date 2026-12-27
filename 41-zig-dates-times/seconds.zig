const std = @import("std");

pub fn main() void {
    const days: i64 = 20_814;
    const hour = 4;
    const minute = 30;

    const timestamp = days * std.time.s_per_day + hour * std.time.s_per_hour + minute * std.time.s_per_min;
    std.debug.print("{d}\n", .{timestamp});
}
