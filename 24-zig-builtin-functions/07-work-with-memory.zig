const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var a: [6]u8 = undefined;
    @memset(&a, '-');
    @memcpy(a[1..4], "abc");
    print("{s}\n", .{a});

    @memmove(a[2..5], a[1..4]);
    print("{s}\n", .{a});

    const lanes: [4]u32 = @splat(7);
    print("{any}\n", .{lanes});
}
