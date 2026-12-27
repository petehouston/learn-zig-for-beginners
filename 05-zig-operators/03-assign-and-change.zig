const std = @import("std");

pub fn main() void {
    var score: u32 = 10;
    score += 5;
    score -= 3;
    score *= 4;
    score /= 6;
    score %= 5;
    std.debug.print("{d}\n", .{score});
}
