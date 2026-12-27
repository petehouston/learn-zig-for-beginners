const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    const values = [_]u32{ 10, 20, 30 };
    const index = try std.fmt.parseInt(usize, args[1], 10);
    std.debug.print("{d}\n", .{values[index]});
}
