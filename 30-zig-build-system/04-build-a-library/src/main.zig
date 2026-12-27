const std = @import("std");
const temperature = @import("temperature");

pub fn main() void {
    std.debug.print("{d}\n", .{temperature.toFahrenheit(20)});
}
