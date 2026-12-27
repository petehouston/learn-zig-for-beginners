const std = @import("std");

pub fn main() void {
    std.debug.print("{s:<12}{s:>8}\n", .{ "item", "price" });
    std.debug.print("{s:<12}{d:>8.2}\n", .{ "coffee", 3.5 });
    std.debug.print("{s:.<12}{d:.>8.2}\n", .{ "sandwich", 11.25 });
    std.debug.print("order {d:0>5}\n", .{42});
    std.debug.print("{0s} {1s} {0s}\n", .{ "tick", "tock" });
}
