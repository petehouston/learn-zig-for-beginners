const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const packet: []const u8 = &.{ 0x7f, 0x45, 0x4c, 0x46, 2, 1 };

    const magic: [4]u8 = packet[0..4].*;
    print("{x}\n", .{magic});
    print("{}\n", .{std.mem.eql(u8, &magic, "\x7fELF")});
}
