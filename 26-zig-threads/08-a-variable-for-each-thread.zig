const std = @import("std");

threadlocal var calls: u32 = 0;

fn work(times: u32, result: *u32) void {
    for (0..times) |_| calls += 1;
    result.* = calls;
}

pub fn main() !void {
    var a: u32 = 0;
    var b: u32 = 0;
    const first = try std.Thread.spawn(.{}, work, .{ 5, &a });
    const second = try std.Thread.spawn(.{}, work, .{ 8, &b });
    first.join();
    second.join();
    std.debug.print("{d} {d} {d}\n", .{ a, b, calls });
}
