const std = @import("std");

fn wrong() []const u8 {
    var buffer = [_]u8{ 'h', 'i' };
    return &buffer;
}

pub fn main() void {
    std.debug.print("{s}\n", .{wrong()});
}
