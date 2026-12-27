const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const line = try stdin.interface.takeDelimiter('\n') orelse return;
    const name = std.mem.trim(u8, line, " \t\r");

    if (name.len == 0) {
        std.debug.print("The name is empty.\n", .{});
        return;
    }
    std.debug.print("[{s}] has {d} bytes\n", .{ name, name.len });
}
