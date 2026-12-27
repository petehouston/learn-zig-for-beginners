const std = @import("std");

var visitors: u32 = 0;

fn enter() void {
    for (0..100_000) |_| visitors += 1;
}

pub fn main() !void {
    var threads: [4]std.Thread = undefined;
    for (&threads) |*thread| thread.* = try std.Thread.spawn(.{}, enter, .{});
    for (threads) |thread| thread.join();
    std.debug.print("{d}\n", .{visitors});
}
