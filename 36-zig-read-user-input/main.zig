const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);
    const in = &stdin.interface;

    std.debug.print("What's your name? ", .{});

    if (try in.takeDelimiter('\n')) |line| {
        std.debug.print("Hello, {s}!\n", .{line});
    } else {
        std.debug.print("\nNo answer.\n", .{});
    }
}
