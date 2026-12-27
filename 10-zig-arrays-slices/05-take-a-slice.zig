const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const days = [_][]const u8{ "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" };

    const work: []const []const u8 = days[0..5];
    const weekend = days[5..];
    const all = &days;

    print("{d} work days, first {s}\n", .{ work.len, work[0] });
    print("{d} weekend days, first {s}\n", .{ weekend.len, weekend[0] });
    print("{d} days\n", .{all.len});

    const start: usize = 2;
    const count: usize = 3;
    for (days[start..][0..count]) |day| print("{s} ", .{day});
    print("\n", .{});
}
