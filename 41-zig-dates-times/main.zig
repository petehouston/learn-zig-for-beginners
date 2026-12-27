const std = @import("std");

pub fn main(init: std.process.Init) void {
    const now = std.Io.Timestamp.now(init.io, .real);

    std.debug.print("{d} s\n", .{now.toSeconds()});
    std.debug.print("{d} ms\n", .{now.toMilliseconds()});
}
