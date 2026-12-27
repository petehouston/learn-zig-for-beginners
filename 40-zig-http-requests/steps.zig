const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    const uri = try std.Uri.parse("http://127.0.0.1:8080/books");
    var request = try client.request(.GET, uri, .{});
    defer request.deinit();
    try request.sendBodiless();

    var redirect_buffer: [8 * 1024]u8 = undefined;
    var response = try request.receiveHead(&redirect_buffer);

    var headers = response.head.iterateHeaders();
    while (headers.next()) |header| {
        std.debug.print("{s} = {s}\n", .{ header.name, header.value });
    }

    var transfer_buffer: [1024]u8 = undefined;
    const in = response.reader(&transfer_buffer);
    const start = try in.take(20);
    std.debug.print("{s}...\n", .{start});
}
