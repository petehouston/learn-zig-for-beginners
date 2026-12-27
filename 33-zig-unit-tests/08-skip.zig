const std = @import("std");
const builtin = @import("builtin");

test "drive letters" {
    if (builtin.target.os.tag != .windows) return error.SkipZigTest;
    try std.testing.expect(std.fs.path.isAbsolute("C:\\Users"));
}

test "always" {
    try std.testing.expect(true);
}
