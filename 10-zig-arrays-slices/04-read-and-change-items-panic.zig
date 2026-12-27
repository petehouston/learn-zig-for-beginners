const std = @import("std");

fn pick(list: []const u32, index: usize) u32 {
    return list[index];
}

pub fn main() void {
    const list = [_]u32{ 10, 20, 30 };
    std.debug.print("{d}\n", .{pick(&list, 3)});
}
