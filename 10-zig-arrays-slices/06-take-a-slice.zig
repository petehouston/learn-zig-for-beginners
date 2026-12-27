const std = @import("std");
const print = std.debug.print;

fn clear(items: []u32) void {
    for (items) |*item| item.* = 0;
}

pub fn main() void {
    var hours = [_]u32{ 8, 8, 7, 9, 6 };
    clear(hours[3..]);
    print("{any}\n", .{hours});

    const copy = hours;
    hours[0] = 1;
    print("{any}\n{any}\n", .{ hours, copy });
}
