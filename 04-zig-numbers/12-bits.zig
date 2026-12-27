const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const n: u8 = 0b0010_1100;
    print("ones            {d}\n", .{@popCount(n)});
    print("leading zeros   {d}\n", .{@clz(n)});
    print("trailing zeros  {d}\n", .{@ctz(n)});
    print("reversed        {b:0>8}\n", .{@bitReverse(n)});
    print("power of two    {}\n", .{std.math.isPowerOfTwo(@as(u32, 64))});
    print("bytes swapped   {x}\n", .{@byteSwap(@as(u32, 0x11223344))});
}
