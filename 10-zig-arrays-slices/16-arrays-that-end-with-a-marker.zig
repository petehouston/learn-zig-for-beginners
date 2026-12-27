const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const word: [:0]const u8 = "hello";
    print("length {d}, after it {d}\n", .{ word.len, word[word.len] });

    const steps = [_:0]u32{ 5, 6, 7 };
    print("{d} items, end mark {d}\n", .{ steps.len, steps[3] });

    const text = "red,green";
    const color = std.mem.sliceTo(text, ',');
    print("{s}\n", .{color});
}
