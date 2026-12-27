const std = @import("std");
const print = std.debug.print;

const Entry = struct {
    name: []const u8,
    action: *const fn (i32, i32) i32,
};

fn add(a: i32, b: i32) i32 {
    return a + b;
}

fn subtract(a: i32, b: i32) i32 {
    return a - b;
}

const menu = [_]Entry{
    .{ .name = "add", .action = add },
    .{ .name = "subtract", .action = subtract },
};

pub fn main() void {
    for (menu) |entry| {
        print("{s}: {d}\n", .{ entry.name, entry.action(9, 4) });
    }
}
