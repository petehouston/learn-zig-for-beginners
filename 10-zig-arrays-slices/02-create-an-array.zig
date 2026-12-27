const std = @import("std");

pub fn main() void {
    var squares: [5]u32 = undefined;
    for (&squares, 1..) |*square, i| {
        square.* = @intCast(i * i);
    }
    std.debug.print("{any}\n", .{squares});
}
