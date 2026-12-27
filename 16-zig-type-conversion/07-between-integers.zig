const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const inputs = [_]i64{ 80, -5, 900 };
    for (inputs) |input| {
        if (std.math.cast(u8, input)) |value| {
            print("{d} fits\n", .{value});
        } else {
            print("{d} does not fit\n", .{input});
        }
    }
    print("{d}\n", .{std.math.lossyCast(u8, @as(i64, 900))});
}
