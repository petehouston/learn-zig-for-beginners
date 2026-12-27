const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var n: u32 = 6;
    var steps: u32 = 0;
    while (true) {
        n = if (n % 2 == 0) n / 2 else 3 * n + 1;
        steps += 1;
        if (n == 1) break;
    }
    print("reached 1 after {d} steps\n", .{steps});
}
