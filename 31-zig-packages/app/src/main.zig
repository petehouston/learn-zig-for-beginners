const std = @import("std");
const textkit = @import("textkit");

pub fn main() void {
    const text = "packages are just folders";
    std.debug.print("{d} words\n", .{textkit.countWords(text)});
}
