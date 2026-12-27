const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

fn ask(io: Io, ms: i64) Io.Cancelable![]const u8 {
    try io.sleep(.fromMilliseconds(ms), .awake);
    return "an answer";
}

const Outcome = union(enum) {
    answer: Io.Cancelable![]const u8,
    timeout: Io.Cancelable!void,
};

fn askWithTimeout(io: Io, ms: i64) !void {
    var buffer: [2]Outcome = undefined;
    var select: Io.Select(Outcome) = .init(io, &buffer);
    defer select.cancelDiscard();

    try select.concurrent(.answer, ask, .{ io, ms });
    try select.concurrent(.timeout, Io.sleep, .{ io, .fromMilliseconds(100), .awake });

    switch (try select.await()) {
        .answer => |text| print("{s}\n", .{try text}),
        .timeout => print("too slow\n", .{}),
    }
}

pub fn main(init: std.process.Init) !void {
    try askWithTimeout(init.io, 10);
    try askWithTimeout(init.io, 5000);
}
