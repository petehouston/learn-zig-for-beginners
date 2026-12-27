const std = @import("std");

var answer: u32 = 0;
var ready: std.atomic.Value(bool) = .init(false);

fn think() void {
    answer = 42;
    ready.store(true, .release);
}

pub fn main() !void {
    const thread = try std.Thread.spawn(.{}, think, .{});
    defer thread.join();

    while (!ready.load(.acquire)) std.atomic.spinLoopHint();
    std.debug.print("{d}\n", .{answer});
}
