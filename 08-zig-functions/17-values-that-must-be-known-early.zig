const std = @import("std");

fn repeat(comptime times: usize, character: u8) [times]u8 {
    return @splat(character);
}

pub fn main() void {
    const line = repeat(20, '=');
    std.debug.print("{s}\n", .{line});
    std.debug.print("{s}\n", .{repeat(3, '!')});
}
