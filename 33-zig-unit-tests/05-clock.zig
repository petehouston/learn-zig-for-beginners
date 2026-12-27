const std = @import("std");

/// Turns minutes into a text such as "2:05".
pub fn clock(buffer: []u8, minutes: u32) ![]u8 {
    return std.fmt.bufPrint(buffer, "{d}:{d:0>2}", .{ minutes / 60, minutes % 60 });
}

test clock {
    var buffer: [8]u8 = undefined;
    try std.testing.expectEqualStrings("2:05", try clock(&buffer, 125));
}
