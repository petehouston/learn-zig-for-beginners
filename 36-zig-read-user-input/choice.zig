const std = @import("std");

const Size = enum { small, medium, large };

fn parseSize(line: []const u8) ?Size {
    var buffer: [16]u8 = undefined;
    const text = std.mem.trim(u8, line, " \t\r");
    if (text.len > buffer.len) return null;
    const lower = std.ascii.lowerString(&buffer, text);
    return std.meta.stringToEnum(Size, lower);
}

pub fn main(init: std.process.Init) !void {
    var in_buffer: [256]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const line = try stdin.interface.takeDelimiter('\n') orelse return;
    const size = parseSize(line) orelse {
        std.debug.print("Choose small, medium or large.\n", .{});
        return;
    };
    const price: u32 = switch (size) {
        .small => 3,
        .medium => 4,
        .large => 5,
    };
    std.debug.print("A {t} coffee is {d} euros.\n", .{ size, price });
}
