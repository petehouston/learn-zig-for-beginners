const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const count: u32 = 1;
    const word = if (count == 1) "file" else "files";
    print("{d} {s}\n", .{ count, word });

    const speed: u32 = 134;
    const fine: u32 = if (speed <= 120) 0 else if (speed <= 140) 60 else 200;
    print("fine: {d}\n", .{fine});
}
