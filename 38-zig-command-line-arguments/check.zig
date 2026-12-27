const std = @import("std");

pub fn main(init: std.process.Init) !u8 {
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len < 2) return 2;

    const file = std.Io.Dir.cwd().openFile(init.io, args[1], .{}) catch {
        std.debug.print("{s}: can't open it\n", .{args[1]});
        return 1;
    };
    defer file.close(init.io);

    return 0;
}
