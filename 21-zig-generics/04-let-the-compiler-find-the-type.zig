const std = @import("std");
const print = std.debug.print;

fn absolute(value: anytype) @TypeOf(value) {
    const zero: @TypeOf(value) = 0;
    return if (value < zero) -value else value;
}

fn sum(items: anytype) @TypeOf(items[0]) {
    var total: @TypeOf(items[0]) = 0;
    for (items) |item| total += item;
    return total;
}

pub fn main() void {
    print("{d} {d}\n", .{ absolute(@as(i32, -4)), absolute(@as(f32, 2.5)) });
    print("{d}\n", .{sum([_]u16{ 100, 250 })});
    print("{d}\n", .{sum(&[_]f64{ 0.5, 0.25 })});
}
