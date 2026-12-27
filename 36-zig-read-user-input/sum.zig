const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const line = try stdin.interface.takeDelimiter('\n') orelse return;
    var parts = std.mem.tokenizeAny(u8, line, " \t\r");

    var sum: f64 = 0;
    while (parts.next()) |part| {
        const number = std.fmt.parseFloat(f64, part) catch {
            std.debug.print("skipped {s}\n", .{part});
            continue;
        };
        sum += number;
    }
    std.debug.print("sum: {d}\n", .{sum});
}
