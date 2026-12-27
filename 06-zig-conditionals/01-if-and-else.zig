const std = @import("std");
const print = std.debug.print;

fn describe(temperature: i32) void {
    if (temperature < 0) {
        print("{d}: freezing\n", .{temperature});
    } else if (temperature < 18) {
        print("{d}: cool\n", .{temperature});
    } else {
        print("{d}: warm\n", .{temperature});
    }
}

pub fn main() void {
    describe(-5);
    describe(12);
    describe(25);
}
