const std = @import("std");
const print = std.debug.print;

fn upload(file_ok: bool) !void {
    print("connect\n", .{});
    defer print("disconnect\n", .{});

    print("create draft\n", .{});
    errdefer print("delete draft\n", .{});

    if (!file_ok) return error.FileDamaged;
    print("publish\n", .{});
}

pub fn main() void {
    upload(true) catch {};
    print("--\n", .{});
    upload(false) catch |err| print("{t}\n", .{err});
}
