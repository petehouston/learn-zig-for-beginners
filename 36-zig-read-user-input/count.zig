const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [4096]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    var lines: usize = 0;
    var empty: usize = 0;
    while (try stdin.interface.takeDelimiter('\n')) |line| {
        lines += 1;
        if (line.len == 0) empty += 1;
    }
    std.debug.print("{d} lines, {d} empty\n", .{ lines, empty });
}
