const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    var scores: [args.len]u32 = undefined;
    scores[0] = 1;
}
