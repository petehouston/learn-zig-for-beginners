const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var in_buffer: [256]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const line = try stdin.interface.takeDelimiter('\n') orelse return;
    const text = std.mem.trim(u8, line, " \t\r");

    const age = std.fmt.parseInt(u8, text, 10) catch |err| {
        switch (err) {
            error.InvalidCharacter => std.debug.print("{s} isn't a whole number.\n", .{text}),
            error.Overflow => std.debug.print("{s} is out of range.\n", .{text}),
        }
        return;
    };
    std.debug.print("Next year you'll be {d}.\n", .{@as(u16, age) + 1});
}
