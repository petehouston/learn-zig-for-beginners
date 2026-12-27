const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var zero: f64 = 0;
    _ = &zero;
    const infinite = 1.0 / zero;
    const not_a_number = zero / zero;

    print("{d} {d} {d}\n", .{ infinite, -infinite, not_a_number });
    print("nan equals itself: {}\n", .{not_a_number == not_a_number});
    print("isNan: {}\n", .{std.math.isNan(not_a_number)});
    print("isInf: {}\n", .{std.math.isInf(infinite)});
}
