const std = @import("std");

pub const default_name = "friend";

pub fn hello(name: []const u8) void {
    line();
    std.debug.print("Hello, {s}!\n", .{name});
    line();
}

fn line() void {
    std.debug.print("------------\n", .{});
}
