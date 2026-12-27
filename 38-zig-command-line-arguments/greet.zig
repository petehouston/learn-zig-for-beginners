const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len != 3) {
        std.debug.print("usage: greet <name> <count>\n", .{});
        std.process.exit(2);
    }

    const name = args[1];
    const count = std.fmt.parseInt(u8, args[2], 10) catch {
        std.process.fatal("{s} isn't a number from 0 to 255", .{args[2]});
    };

    for (0..count) |_| std.debug.print("Hello, {s}!\n", .{name});
}
