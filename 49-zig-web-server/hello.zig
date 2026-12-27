const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const address: std.Io.net.IpAddress = .{ .ip4 = .loopback(8080) };
    var server = try address.listen(io, .{ .reuse_address = true });
    defer server.deinit(io);
    std.debug.print("open http://127.0.0.1:8080\n", .{});

    while (true) {
        const stream = try server.accept(io);
        defer stream.close(io);

        var in_buffer: [8 * 1024]u8 = undefined;
        var out_buffer: [8 * 1024]u8 = undefined;
        var reader = stream.reader(io, &in_buffer);
        var writer = stream.writer(io, &out_buffer);
        var http: std.http.Server = .init(&reader.interface, &writer.interface);

        var request = http.receiveHead() catch continue;
        std.debug.print("{t} {s}\n", .{ request.head.method, request.head.target });
        request.respond("Hello from Zig!\n", .{ .keep_alive = false }) catch continue;
    }
}
