const std = @import("std");

const text = @embedFile("motd.txt");
const words = blk: {
    var count = 0;
    var it = std.mem.tokenizeAny(u8, text, " \n");
    while (it.next()) |_| count += 1;
    break :blk count;
};

pub fn main() void {
    std.debug.print("{s}({d} words)\n", .{ text, words });
}
