const std = @import("std");
const print = std.debug.print;

fn power(comptime exponent: u32, base: u64) u64 {
    var result: u64 = 1;
    inline for (0..exponent) |_| result *= base;
    return result;
}

fn Matrix(comptime rows: usize, comptime columns: usize) type {
    return [rows][columns]f32;
}

pub fn main() void {
    print("{d}\n", .{power(3, 5)});

    const m: Matrix(2, 3) = .{ .{ 1, 2, 3 }, .{ 4, 5, 6 } };
    print("{d} rows, {d} columns\n", .{ m.len, m[0].len });
}
