const std = @import("std");

fn greeting(hour: u5) []const u8 {
    return switch (hour) {
        5...11 => "Good morning",
        12...17 => "Good afternoon",
        else => "Good evening",
    };
}

test "the greeting changes at noon" {
    try std.testing.expectEqualStrings("Good morning", greeting(11));
    try std.testing.expectEqualStrings("Good afternoon", greeting(12));
}
