const std = @import("std");
const print = std.debug.print;

fn count(name: []const u8, limit: u32) void {
    var sum: u64 = 0;
    for (0..limit) |i| sum += i;
    print("{s} counted to {d}\n", .{ name, sum });
}

pub fn main() !void {
    const thread = try std.Thread.spawn(.{}, count, .{ "helper", 1000 });
    thread.join();
    print("helper is done\n", .{});

    print("{d} cores\n", .{try std.Thread.getCpuCount()});
}
