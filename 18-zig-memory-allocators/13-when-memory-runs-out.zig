const std = @import("std");
const Allocator = std.mem.Allocator;

fn makePair(gpa: Allocator, text: []const u8) !void {
    const first = try gpa.dupe(u8, text);
    defer gpa.free(first);
    const second = try gpa.dupe(u8, text);
    defer gpa.free(second);
}

test "no leak when memory runs out" {
    try std.testing.checkAllAllocationFailures(
        std.testing.allocator,
        makePair,
        .{"hello"},
    );
}
