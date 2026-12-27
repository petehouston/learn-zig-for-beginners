const std = @import("std");
const print = std.debug.print;

const base = "/home/sam";
const config = base ++ "/.config";

pub fn main() void {
    print("{s}\n", .{config});

    const weekdays = [_]u8{ 1, 2, 3, 4, 5 };
    const weekend = [_]u8{ 6, 7 };
    const week = weekdays ++ weekend;
    print("{any} has {d} days\n", .{ week, week.len });

    const line: [12]u8 = @splat('-');
    print("{s}\n", .{line});
}
