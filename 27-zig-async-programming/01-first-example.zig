const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    try io.sleep(.fromMilliseconds(20), .awake);
    std.debug.print("rested\n", .{});
}
