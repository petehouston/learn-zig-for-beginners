const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const primes: [4]u32 = .{ 2, 3, 5, 7 };
    const vowels = [_]u8{ 'a', 'e', 'i', 'o', 'u' };
    const zeros: [6]u32 = @splat(0);
    const mixed = [_]u32{ 1, 2 } ++ [_]u32{ 8, 9 };

    print("{any}\n", .{primes});
    print("{s} has {d}\n", .{ vowels, vowels.len });
    print("{any}\n", .{zeros});
    print("{any}\n", .{mixed});
}
