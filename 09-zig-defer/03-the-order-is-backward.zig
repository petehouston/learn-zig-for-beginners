const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("socks on\n", .{});
    defer print("socks off\n", .{});

    print("shoes on\n", .{});
    defer print("shoes off\n", .{});

    print("walk\n", .{});
}
