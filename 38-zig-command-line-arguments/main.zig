const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    for (args, 0..) |arg, i| {
        std.debug.print("{d}: {s}\n", .{ i, arg });
    }
}
