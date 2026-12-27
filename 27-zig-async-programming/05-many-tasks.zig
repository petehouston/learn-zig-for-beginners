const std = @import("std");
const Io = std.Io;

fn check(io: Io, host: []const u8, up: *bool) Io.Cancelable!void {
    try io.sleep(.fromMilliseconds(10), .awake);
    up.* = !std.mem.eql(u8, host, "web03");
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const hosts = [_][]const u8{ "web01", "web02", "web03", "db01" };
    var up: [hosts.len]bool = @splat(false);

    var group: Io.Group = .init;
    defer group.cancel(io);
    for (hosts, &up) |host, *result| {
        group.async(io, check, .{ io, host, result });
    }
    try group.await(io);

    for (hosts, up) |host, ok| {
        std.debug.print("{s} {s}\n", .{ host, if (ok) "up" else "down" });
    }
}
