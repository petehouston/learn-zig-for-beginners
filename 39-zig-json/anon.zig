const std = @import("std");

pub fn main() void {
    const port: u16 = 8080;
    std.debug.print("{f}\n", .{std.json.fmt(.{
        .ok = true,
        .server = .{ .host = "web01", .port = port },
        .names = .{ "a \"quoted\" word", "two\nlines" },
    }, .{})});
}
