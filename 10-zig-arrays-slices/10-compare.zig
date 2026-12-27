const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a = [_]u32{ 1, 2, 3 };
    const b = [_]u32{ 1, 2, 4 };

    print("{}\n", .{std.mem.eql(u32, &a, &b)});
    print("{?d}\n", .{std.mem.findDiff(u32, &a, &b)});
    print("{t}\n", .{std.mem.order(u32, &a, &b)});
    print("{}\n", .{std.mem.startsWith(u32, &a, &.{ 1, 2 })});
}
