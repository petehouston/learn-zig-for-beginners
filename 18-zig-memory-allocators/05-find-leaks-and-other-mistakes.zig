const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const lost = try init.gpa.alloc(u8, 100);
    std.debug.print("{d} bytes, and nobody frees them\n", .{lost.len});
}
