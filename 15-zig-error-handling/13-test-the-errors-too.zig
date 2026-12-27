const std = @import("std");

fn parsePort(text: []const u8) !u16 {
    const port = try std.fmt.parseInt(u16, text, 10);
    if (port == 0) return error.PortZero;
    return port;
}

test "a valid port" {
    try std.testing.expectEqual(8080, try parsePort("8080"));
}

test "bad ports are refused" {
    try std.testing.expectError(error.PortZero, parsePort("0"));
    try std.testing.expectError(error.Overflow, parsePort("70000"));
    try std.testing.expectError(error.InvalidCharacter, parsePort("80a"));
}
