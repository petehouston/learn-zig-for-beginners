const std = @import("std");
const print = std.debug.print;

const Level = enum(u8) { low = 1, mid = 5, high = 9 };

pub fn main() void {
    const votes = [_]bool{ true, false, true, true };
    var yes: u32 = 0;
    for (votes) |vote| yes += @intFromBool(vote);
    print("{d} votes\n", .{yes});

    const digit: u8 = '7';
    print("{d} {d}\n", .{ digit, digit - '0' });

    print("{d}\n", .{@backingInt(Level.mid)});
    const level: Level = @fromBackingInt(9);
    print("{t}\n", .{level});
}
