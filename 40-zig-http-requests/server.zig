const std = @import("std");
const http = std.http;

const books =
    \\[{"id":1,"title":"Emma","year":1815},{"id":2,"title":"Dracula","year":1897}]
;

fn answer(request: *http.Server.Request, io: std.Io, gpa: std.mem.Allocator) !void {
    const path = request.head.target;
    const post = request.head.method == .POST;

    if (std.mem.eql(u8, path, "/books") and post) {
        var buffer: [1024]u8 = undefined;
        const body = try request.readerExpectNone(&buffer).allocRemaining(gpa, .limited(4096));
        defer gpa.free(body);
        std.debug.print("received {s}\n", .{body});
        try request.respond("{\"id\":3}", .{ .status = .created, .keep_alive = false });
    } else if (std.mem.eql(u8, path, "/books")) {
        try request.respond(books, .{
            .keep_alive = false,
            .extra_headers = &.{.{ .name = "content-type", .value = "application/json" }},
        });
    } else if (std.mem.eql(u8, path, "/old")) {
        try request.respond("", .{
            .status = .found,
            .keep_alive = false,
            .extra_headers = &.{.{ .name = "location", .value = "/books" }},
        });
    } else if (std.mem.eql(u8, path, "/slow")) {
        try io.sleep(.fromSeconds(5), .awake);
        try request.respond("finally\n", .{ .keep_alive = false });
    } else if (std.mem.eql(u8, path, "/private")) {
        var headers = request.iterateHeaders();
        while (headers.next()) |header| {
            if (std.ascii.eqlIgnoreCase(header.name, "authorization")) {
                return request.respond("Welcome back\n", .{ .keep_alive = false });
            }
        }
        try request.respond("Who are you?\n", .{ .status = .unauthorized, .keep_alive = false });
    } else {
        try request.respond("Nothing here\n", .{ .status = .not_found, .keep_alive = false });
    }
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const address: std.Io.net.IpAddress = .{ .ip4 = .loopback(8080) };
    var server = try address.listen(io, .{ .reuse_address = true });
    defer server.deinit(io);
    std.debug.print("listening on http://127.0.0.1:8080\n", .{});

    while (true) {
        const stream = try server.accept(io);
        defer stream.close(io);

        var in_buffer: [4096]u8 = undefined;
        var out_buffer: [4096]u8 = undefined;
        var in = stream.reader(io, &in_buffer);
        var out = stream.writer(io, &out_buffer);
        var connection: http.Server = .init(&in.interface, &out.interface);

        var request = connection.receiveHead() catch continue;
        answer(&request, io, init.gpa) catch |err| std.debug.print("{t}\n", .{err});
    }
}
