const std = @import("std");
const print = std.debug.print;

fn work(fail: bool) !void {
    defer print("1 always\n", .{});
    errdefer print("2 on error\n", .{});
    defer print("3 always\n", .{});

    if (fail) return error.Broken;
}

pub fn main() void {
    work(false) catch {};
    print("--\n", .{});
    work(true) catch {};
}
