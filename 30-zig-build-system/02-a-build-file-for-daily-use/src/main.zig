const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    const name = if (args.len > 1) args[1] else "world";
    std.debug.print("hello {s}\n", .{name});
}

test "the truth" {
    try std.testing.expect(1 + 1 == 2);
}
