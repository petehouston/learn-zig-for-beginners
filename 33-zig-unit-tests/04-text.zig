const std = @import("std");

test "greeting" {
    try std.testing.expectEqualStrings("Good morning, Mia", "Good evening, Mia");
}
