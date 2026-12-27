const std = @import("std");
const Io = std.Io;

fn countPrimes(from: u32, to: u32, total: *std.atomic.Value(u32)) void {
    var found: u32 = 0;
    for (from..to) |n| {
        if (n < 2) continue;
        var divisor: usize = 2;
        const prime = while (divisor * divisor <= n) : (divisor += 1) {
            if (n % divisor == 0) break false;
        } else true;
        if (prime) found += 1;
    }
    _ = total.fetchAdd(found, .monotonic);
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var total: std.atomic.Value(u32) = .init(0);

    var group: Io.Group = .init;
    defer group.cancel(io);
    for (0..20) |i| {
        const start: u32 = @intCast(i * 5000);
        group.async(io, countPrimes, .{ start, start + 5000, &total });
    }
    try group.await(io);

    std.debug.print("{d} primes below 100000\n", .{total.load(.monotonic)});
}
