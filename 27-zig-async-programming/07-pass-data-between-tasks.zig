const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

fn produce(io: Io, queue: *Io.Queue(u32)) !void {
    defer queue.close(io);
    for (1..6) |i| {
        try io.sleep(.fromMilliseconds(5), .awake);
        try queue.putOne(io, @intCast(i * i));
    }
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var buffer: [2]u32 = undefined;
    var queue: Io.Queue(u32) = .init(&buffer);

    var producer = try io.concurrent(produce, .{ io, &queue });
    defer producer.cancel(io) catch {};

    while (queue.getOne(io)) |number| {
        print("got {d}\n", .{number});
    } else |err| switch (err) {
        error.Closed => print("no more\n", .{}),
        error.Canceled => return err,
    }
}
