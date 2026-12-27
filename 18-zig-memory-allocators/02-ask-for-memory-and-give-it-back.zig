const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const count: usize = 5;
    const numbers = try gpa.alloc(u32, count);
    defer gpa.free(numbers);

    for (numbers, 0..) |*n, i| n.* = @intCast(i * 10);
    std.debug.print("{any}\n", .{numbers});
}
