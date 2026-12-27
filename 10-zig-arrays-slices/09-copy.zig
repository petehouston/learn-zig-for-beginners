const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const source = [_]u8{ 1, 2, 3 };
    var target: [6]u8 = @splat(0);

    @memcpy(target[2..5], &source);
    print("{any}\n", .{target});

    @memset(target[0..3], 9);
    print("{any}\n", .{target});

    @memmove(target[1..], target[0 .. target.len - 1]);
    target[0] = 7;
    print("{any}\n", .{target});
}
