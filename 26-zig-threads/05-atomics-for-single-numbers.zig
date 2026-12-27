const std = @import("std");

var visitors: std.atomic.Value(u32) = .init(0);

fn enter() void {
    for (0..100_000) |_| _ = visitors.fetchAdd(1, .monotonic);
}

pub fn main() !void {
    var threads: [4]std.Thread = undefined;
    for (&threads) |*thread| thread.* = try std.Thread.spawn(.{}, enter, .{});
    for (threads) |thread| thread.join();
    std.debug.print("{d}\n", .{visitors.load(.monotonic)});
}
