const std = @import("std");

pub fn main() void {
    var buffer: [256]u8 = undefined;
    const text = std.fmt.bufPrint(&buffer, "{d} bytes on the stack", .{buffer.len}) catch return;
    std.debug.print("{s}\n", .{text});
}
