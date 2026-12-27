const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const start = std.Io.Clock.Timestamp.now(io, .awake);

    for (1..4) |i| {
        const step: std.Io.Clock.Duration = .{
            .raw = .fromMilliseconds(@intCast(i * 50)),
            .clock = .awake,
        };
        try start.addDuration(step).wait(io);
        std.debug.print("tick {d}\n", .{i});
    }
}
