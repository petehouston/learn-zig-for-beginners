const std = @import("std");
const print = std.debug.print;

fn factorial(n: u64) u64 {
    if (n <= 1) return 1;
    return n * factorial(n - 1);
}

fn hanoi(discs: u32, from: u8, to: u8, spare: u8) u32 {
    if (discs == 0) return 0;
    const before = hanoi(discs - 1, from, spare, to);
    if (discs == 3) print("largest disc: {c} to {c}\n", .{ from, to });
    const after = hanoi(discs - 1, spare, to, from);
    return before + 1 + after;
}

pub fn main() void {
    print("{d}\n", .{factorial(10)});
    print("{d} moves\n", .{hanoi(3, 'A', 'C', 'B')});
}
