const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [4096]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const text = try stdin.interface.allocRemaining(init.gpa, .limited(1024 * 1024));
    defer init.gpa.free(text);

    std.debug.print("{d} bytes\n", .{text.len});
}
