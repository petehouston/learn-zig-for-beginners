const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var count: u32 = 1;
    defer print("deferred sees {d}\n", .{count});
    count = 100;
}
