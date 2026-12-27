const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var queue = [_][]const u8{ "Ana", "Ben", "Cho" };

    print("first: {s}\n", .{queue[0]});
    print("last: {s}\n", .{queue[queue.len - 1]});

    queue[1] = "Bea";
    std.mem.swap([]const u8, &queue[0], &queue[2]);
    for (queue) |name| print("{s} ", .{name});
    print("\n", .{});
}
