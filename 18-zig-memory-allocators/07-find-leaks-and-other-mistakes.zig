const std = @import("std");

fn makeBadge(gpa: std.mem.Allocator, id: u32) ![]u8 {
    return gpa.print("badge {d}", .{id});
}

test "badge text" {
    const text = try makeBadge(std.testing.allocator, 7);
    try std.testing.expectEqualStrings("badge 7", text);
}
