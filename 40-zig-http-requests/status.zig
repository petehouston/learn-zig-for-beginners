const std = @import("std");

fn get(client: *std.http.Client, gpa: std.mem.Allocator, url: []const u8) ![]u8 {
    var body: std.Io.Writer.Allocating = .init(gpa);
    defer body.deinit();

    const result = try client.fetch(.{
        .location = .{ .url = url },
        .response_writer = &body.writer,
    });
    switch (result.status.class()) {
        .success => return body.toOwnedSlice(),
        .client_error => {
            std.debug.print("{s}: {s}\n", .{ url, result.status.phrase() orelse "unknown" });
            return error.RequestRefused;
        },
        else => return error.ServerTrouble,
    }
}

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    for ([_][]const u8{ "/old", "/nowhere" }) |path| {
        var url_buffer: [128]u8 = undefined;
        const url = try std.fmt.bufPrint(&url_buffer, "http://127.0.0.1:8080{s}", .{path});

        const text = get(&client, init.gpa, url) catch |err| {
            std.debug.print("{t}\n", .{err});
            continue;
        };
        defer init.gpa.free(text);
        std.debug.print("{s}: {d} bytes\n", .{ path, text.len });
    }
}
