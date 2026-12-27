const std = @import("std");

fn countPrimes(limit: u32) u32 {
    var count: u32 = 0;
    for (2..limit) |n| {
        var divisor: usize = 2;
        while (divisor * divisor <= n) : (divisor += 1) {
            if (n % divisor == 0) break;
        } else count += 1;
    }
    return count;
}

pub fn main(init: std.process.Init) void {
    const start = std.Io.Timestamp.now(init.io, .awake);
    const primes = countPrimes(200_000);
    const elapsed = start.untilNow(init.io, .awake);

    std.debug.print("{d} primes in {f}\n", .{ primes, elapsed });
    std.debug.print("{d} ms\n", .{elapsed.toMilliseconds()});
}
