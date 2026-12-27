const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const row = .{ "Mia", 34, 1.68, true };
    inline for (row) |value| {
        print("{s:<14} ", .{@typeName(@TypeOf(value))});
        switch (@typeInfo(@TypeOf(value))) {
            .pointer => print("{s}\n", .{value}),
            else => print("{any}\n", .{value}),
        }
    }
}
