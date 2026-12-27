const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

fn load(io: Io, name: []const u8, ms: i64) !usize {
    try io.sleep(.fromMilliseconds(ms), .awake);
    print("{s} is here\n", .{name});
    return name.len;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var header = io.async(load, .{ io, "header", 60 });
    defer _ = header.cancel(io) catch {};
    var article = io.async(load, .{ io, "article", 20 });
    defer _ = article.cancel(io) catch {};

    print("both started\n", .{});
    const total = try header.await(io) + try article.await(io);
    print("{d} letters\n", .{total});
}
