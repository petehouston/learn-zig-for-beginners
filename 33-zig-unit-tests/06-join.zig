const std = @import("std");

fn fullName(gpa: std.mem.Allocator, first: []const u8, last: []const u8) ![]u8 {
    return std.mem.concat(gpa, u8, &.{ first, " ", last });
}

test fullName {
    const gpa = std.testing.allocator;
    const name = try fullName(gpa, "Mia", "Berg");
    defer gpa.free(name);
    try std.testing.expectEqualStrings("Mia Berg", name);
}
