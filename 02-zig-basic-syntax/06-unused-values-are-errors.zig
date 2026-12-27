const std = @import("std");

fn double(n: u32) u32 {
    return n * 2;
}

fn greet(name: []const u8, unused_yet: u32) void {
    _ = unused_yet;
    std.debug.print("hello {s}\n", .{name});
}

pub fn main() void {
    _ = double(4);
    greet("Mia", 1);
}
