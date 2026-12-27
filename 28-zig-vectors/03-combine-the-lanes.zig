const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const v: @Vector(4, i32) = .{ 7, -2, 9, 4 };

    print("sum {d}\n", .{@reduce(.Add, v)});
    print("product {d}\n", .{@reduce(.Mul, v)});
    print("min {d}, max {d}\n", .{ @reduce(.Min, v), @reduce(.Max, v) });
}
