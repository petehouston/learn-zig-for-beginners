const std = @import("std");

pub fn main() void {
    const name = "Sam";
    const unread = 3;
    std.debug.print("Hi {s}, you have {d} new messages.\n", .{ name, unread });
}
