const std = @import("std");
const print = std.debug.print;

fn countdown(from: u32) void {
    var n = from;
    while (n > 0) : (n -= 1) print("{d} ", .{n});
    print("go\n", .{});
}

fn addBonus(score: *u32, bonus: u32) void {
    score.* += bonus;
}

fn swap(a: *u32, b: *u32) void {
    const old = a.*;
    a.* = b.*;
    b.* = old;
}

pub fn main() void {
    countdown(3);

    var left: u32 = 10;
    var right: u32 = 70;
    addBonus(&left, 5);
    swap(&left, &right);
    print("{d} {d}\n", .{ left, right });
}
