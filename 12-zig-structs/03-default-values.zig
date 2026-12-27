const std = @import("std");
const print = std.debug.print;

const Server = struct {
    host: []const u8 = "localhost",
    port: u16 = 8080,
    max_users: ?u32 = null,
};

pub fn main() void {
    const plain: Server = .{};
    const custom: Server = .{ .host = "web01", .port = 443 };

    print("{s}:{d}\n", .{ plain.host, plain.port });
    print("{s}:{d}\n", .{ custom.host, custom.port });
}
