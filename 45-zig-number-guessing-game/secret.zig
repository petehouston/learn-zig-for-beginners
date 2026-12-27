const std = @import("std");

pub fn main(init: std.process.Init) void {
    var fixed: std.Random.DefaultPrng = .init(42);
    std.debug.print("always the same: {d}\n", .{fixed.random().intRangeAtMost(u8, 1, 100)});

    const source: std.Random.IoSource = .{ .io = init.io };
    const secret = source.interface().intRangeAtMost(u8, 1, 100);
    if (secret >= 1 and secret <= 100) std.debug.print("always in range\n", .{});
}
