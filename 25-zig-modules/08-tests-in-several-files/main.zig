const std = @import("std");
const math = @import("math.zig");

test {
    _ = math;
    _ = @import("shapes.zig");
}

test "square" {
    try std.testing.expectEqual(9, math.square(3));
}
