const std = @import("std");

pub fn main() void {
    const winner: ?u32 = null;
    if (winner == null) std.debug.print("no winner yet\n", .{});
    if (winner != null) std.debug.print("we have a winner\n", .{});
}
