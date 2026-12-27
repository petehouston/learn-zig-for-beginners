const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const list = try init.gpa.alloc(u32, 4);
    list[0] = 1;
    std.debug.print("{d}\n", .{list[0]});
}
