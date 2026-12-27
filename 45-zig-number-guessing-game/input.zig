const std = @import("std");

pub fn readLine(in: *std.Io.Reader) !?[]const u8 {
    const line = try in.takeDelimiter('\n') orelse return null;
    return std.mem.trim(u8, line, " \t\r");
}

pub fn askNumber(in: *std.Io.Reader, max: u16) !?u16 {
    while (true) {
        std.debug.print("Your guess: ", .{});
        const text = try readLine(in) orelse return null;
        const number = std.fmt.parseInt(u16, text, 10) catch 0;
        if (number >= 1 and number <= max) return number;
        std.debug.print("Please type a number from 1 to {d}.\n", .{max});
    }
}

test "only good numbers come through" {
    var in: std.Io.Reader = .fixed("fifty\n0\n101\n 50 \n");
    try std.testing.expectEqual(50, try askNumber(&in, 100));
    try std.testing.expectEqual(null, try askNumber(&in, 100));
}
