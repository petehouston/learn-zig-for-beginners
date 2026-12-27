const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

fn download(io: Io) !u32 {
    print("open connection\n", .{});
    defer print("close connection\n", .{});

    var blocks: u32 = 0;
    while (blocks < 1000) : (blocks += 1) {
        try io.sleep(.fromMilliseconds(10), .awake);
    }
    return blocks;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var task = try io.concurrent(download, .{io});
    try io.sleep(.fromMilliseconds(35), .awake);

    if (task.cancel(io)) |blocks| {
        print("finished with {d}\n", .{blocks});
    } else |err| {
        print("{t}\n", .{err});
    }
}
