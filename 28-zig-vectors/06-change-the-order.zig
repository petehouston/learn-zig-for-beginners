const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const rgba: @Vector(4, u8) = .{ 10, 20, 30, 255 };
    const bgra = @shuffle(u8, rgba, undefined, [4]i32{ 2, 1, 0, 3 });
    print("{any}\n", .{bgra});

    const left: @Vector(2, u8) = .{ 1, 2 };
    const right: @Vector(2, u8) = .{ 8, 9 };
    print("{any}\n", .{@shuffle(u8, left, right, [4]i32{ 0, -1, 1, -2 })});
}
