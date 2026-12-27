const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var savings: f64 = 1000;
    var years: u32 = 0;
    while (savings < 1500) {
        savings *= 1.05;
        years += 1;
    }
    print("{d} years, {d:.2}\n", .{ years, savings });
}
