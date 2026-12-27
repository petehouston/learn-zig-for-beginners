const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var numbers = [_]u32{ 10, 20, 30, 40 };

    const one: *u32 = &numbers[1];
    const all: *[4]u32 = &numbers;
    const slice: []u32 = numbers[1..3];
    const many: [*]u32 = &numbers;

    one.* = 21;
    print("{d} {d}\n", .{ all[1], all.len });
    print("{any}\n", .{slice});
    print("{d}\n", .{many[2]});
    print("{any}\n", .{many[0..2]});
}
