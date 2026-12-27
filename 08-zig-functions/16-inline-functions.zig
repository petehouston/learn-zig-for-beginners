const std = @import("std");

inline fn kilobytes(comptime n: u32) u32 {
    return n * 1024;
}

pub fn main() void {
    var buffer: [kilobytes(2)]u8 = undefined;
    @memset(&buffer, 0);
    std.debug.print("{d} bytes\n", .{buffer.len});
}
