const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [16]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);
    const in = &stdin.interface;

    var line: std.Io.Writer.Allocating = .init(init.gpa);
    defer line.deinit();

    while (true) {
        line.clearRetainingCapacity();
        _ = try in.streamDelimiterEnding(&line.writer, '\n');
        const at_end = in.bufferedLen() == 0;
        if (!at_end) in.toss(1);
        if (at_end and line.written().len == 0) break;
        std.debug.print("{d}: {s}\n", .{ line.written().len, line.written() });
        if (at_end) break;
    }
}
