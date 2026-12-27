const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const runners = [_][]const u8{ "Ana", "Ben", "Cho" };
    const minutes = [_]u32{ 42, 45, 51 };

    for (runners, 1..) |name, place| {
        print("{d}. {s}\n", .{ place, name });
    }

    for (runners, minutes) |name, time| {
        print("{s} needed {d} minutes\n", .{ name, time });
    }

    for (runners, minutes, 0..) |name, time, i| {
        print("{d}:{s}:{d} ", .{ i, name, time });
    }
    print("\n", .{});
}
