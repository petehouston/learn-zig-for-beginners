const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    const text = try std.json.Stringify.valueAlloc(init.gpa, .{ .title = "Ulysses", .year = 1922 }, .{});
    defer init.gpa.free(text);

    var body: std.Io.Writer.Allocating = .init(init.gpa);
    defer body.deinit();

    const result = try client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:8080/books" },
        .method = .POST,
        .payload = text,
        .headers = .{ .content_type = .{ .override = "application/json" } },
        .response_writer = &body.writer,
    });
    std.debug.print("{t}: {s}\n", .{ result.status, body.written() });
}
