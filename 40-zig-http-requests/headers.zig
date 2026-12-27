const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    var body: std.Io.Writer.Allocating = .init(init.gpa);
    defer body.deinit();

    const token = init.environ_map.get("API_TOKEN") orelse "secret123";
    var login_buffer: [256]u8 = undefined;
    const login = try std.fmt.bufPrint(&login_buffer, "Bearer {s}", .{token});

    const result = try client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:8080/private" },
        .headers = .{
            .authorization = .{ .override = login },
            .user_agent = .{ .override = "bookworm/1.0" },
        },
        .extra_headers = &.{
            .{ .name = "accept", .value = "application/json" },
        },
        .response_writer = &body.writer,
    });
    std.debug.print("{t}: {s}", .{ result.status, body.written() });
}
