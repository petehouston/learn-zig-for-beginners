const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var client: std.http.Client = .{ .allocator = init.gpa, .io = init.io };
    defer client.deinit();

    const result = client.fetch(.{
        .location = .{ .url = "http://127.0.0.1:9999/" },
    }) catch |err| {
        switch (err) {
            error.ConnectionRefused => std.debug.print("Nobody is listening there.\n", .{}),
            error.UnknownHostName => std.debug.print("There's no such server.\n", .{}),
            else => std.debug.print("That didn't work: {t}\n", .{err}),
        }
        return;
    };
    std.debug.print("{t}\n", .{result.status});
}
