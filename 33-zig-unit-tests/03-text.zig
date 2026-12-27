const std = @import("std");
const testing = std.testing;

fn initial(name: []const u8) !u8 {
    if (name.len == 0) return error.EmptyName;
    return std.ascii.toUpper(name[0]);
}

const User = struct { name: []const u8, tags: []const []const u8 };

test "first letter" {
    try testing.expectEqual('M', try initial("mia"));
    try testing.expectError(error.EmptyName, initial(""));
}

test "slices" {
    var numbers = [_]u32{ 3, 1, 2 };
    std.mem.sort(u32, &numbers, {}, std.sort.asc(u32));
    try testing.expectEqualSlices(u32, &.{ 1, 2, 3 }, &numbers);
}

test "structs" {
    const a: User = .{ .name = "Ana", .tags = &.{ "admin", "staff" } };
    var buffer: [8]u8 = undefined;
    const name = try std.fmt.bufPrint(&buffer, "{s}", .{"Ana"});
    const b: User = .{ .name = name, .tags = &.{ "admin", "staff" } };
    try testing.expectEqualDeep(a, b);
}

test "floats" {
    const parts = [_]f64{ 0.1, 0.2 };
    try testing.expectApproxEqAbs(0.3, parts[0] + parts[1], 0.0001);
}
