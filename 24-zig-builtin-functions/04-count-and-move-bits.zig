const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const n: u8 = 0b0010_1100;
    print("ones {d}\n", .{@popCount(n)});
    print("zeros in front {d}\n", .{@clz(n)});
    print("zeros at the end {d}\n", .{@ctz(n)});
    print("reversed {b:0>8}\n", .{@bitReverse(n)});

    const word: u32 = 0x11223344;
    print("bytes swapped {x}\n", .{@byteSwap(word)});
}
