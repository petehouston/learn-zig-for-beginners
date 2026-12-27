const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("{d}\n", .{2 + 3 * 4});
    print("{d}\n", .{(2 + 3) * 4});
    print("{d}\n", .{1 + 1 << 3});
    print("{}\n", .{5 & 1 == 1});

    const bonus: ?u32 = null;
    print("{d}\n", .{10 + (bonus orelse 0)});
}
