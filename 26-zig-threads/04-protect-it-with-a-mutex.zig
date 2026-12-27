const std = @import("std");
const Io = std.Io;

const Counter = struct {
    mutex: Io.Mutex = .init,
    value: u32 = 0,

    fn add(counter: *Counter, io: Io) void {
        counter.mutex.lockUncancelable(io);
        defer counter.mutex.unlock(io);
        counter.value += 1;
    }
};

fn enter(counter: *Counter, io: Io) void {
    for (0..10_000) |_| counter.add(io);
}

pub fn main(init: std.process.Init) !void {
    var counter: Counter = .{};
    var threads: [4]std.Thread = undefined;
    for (&threads) |*thread| {
        thread.* = try std.Thread.spawn(.{}, enter, .{ &counter, init.io });
    }
    for (threads) |thread| thread.join();
    std.debug.print("{d}\n", .{counter.value});
}
