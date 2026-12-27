const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const values = [_]f64{ 2.4, 2.5, -2.5, -2.6 };
    print("{s:>6}{s:>7}{s:>7}{s:>7}{s:>7}\n", .{ "value", "round", "floor", "ceil", "trunc" });
    for (values) |v| {
        const round: f64 = @round(v);
        const floor: f64 = @floor(v);
        const ceil: f64 = @ceil(v);
        const trunc: f64 = @trunc(v);
        print("{d:>6}{d:>7}{d:>7}{d:>7}{d:>7}\n", .{ v, round, floor, ceil, trunc });
    }

    const price: f64 = 19.987;
    print("{d:.2}\n", .{price});
    const cents: i64 = @round(price * 100);
    print("{d}\n", .{cents});
}
