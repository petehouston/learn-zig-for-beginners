const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const squares = try gpa.alloc(u32, 6);
    defer gpa.free(squares);

    for (squares, 0..) |*square, i| {
        square.* = @intCast(i * i);
    }
    std.debug.print("{any}\n", .{squares});
}
