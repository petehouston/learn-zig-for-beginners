const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const readings = [_]i32{ 12, -1, 15, 18, 999, 14 };

    for (readings) |r| {
        if (r < 0) continue;
        if (r > 100) break;
        print("{d} ", .{r});
    }
    print("\n", .{});
}
