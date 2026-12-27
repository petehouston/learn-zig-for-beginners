const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const cities = [_][]const u8{ "Oslo", "Lima", "Hanoi" };

    for (cities) |city| {
        print("{s}\n", .{city});
    }
}
