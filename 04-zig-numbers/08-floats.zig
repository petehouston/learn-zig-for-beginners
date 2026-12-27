const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a: f64 = 0.1;
    const b: f64 = 0.2;
    print("{d}\n", .{a + b});
    print("equal to 0.3: {}\n", .{a + b == 0.3});
    print("close to 0.3: {}\n", .{std.math.approxEqAbs(f64, a + b, 0.3, 1e-9)});

    const third32: f32 = 1.0 / 3.0;
    const third64: f64 = 1.0 / 3.0;
    print("{d}\n{d}\n", .{ third32, third64 });
}
