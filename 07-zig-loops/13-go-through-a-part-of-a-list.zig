const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const levels = [_]i32{ 14, 17, 16, 21, 20 };

    for (levels[1..]) |level| print("{d} ", .{level});
    print("\n", .{});

    for (levels[0..3]) |level| print("{d} ", .{level});
    print("\n", .{});

    for (levels[0 .. levels.len - 1], levels[1..]) |before, after| {
        print("{d} ", .{after - before});
    }
    print("\n", .{});
}
