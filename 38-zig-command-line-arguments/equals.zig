const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    for (args[1..]) |arg| {
        const name, const value = std.mem.cutScalar(u8, arg, '=') orelse .{ arg, "" };
        std.debug.print("name {s}, value {q}\n", .{ name, value });
    }
}
