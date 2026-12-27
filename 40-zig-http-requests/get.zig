const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    var body: std.Io.Writer.Allocating = .init(init.gpa);
    defer body.deinit();

    const result = try client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:8080/books" },
        .response_writer = &body.writer,
    });

    std.debug.print("{d} {t}\n", .{ @backingInt(result.status), result.status });
    std.debug.print("{s}\n", .{body.written()});
}
