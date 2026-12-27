const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const a: u8 = 0b1100_1010;
    const b: u8 = 0b0000_1111;

    print("and  {b:0>8}\n", .{a & b});
    print("or   {b:0>8}\n", .{a | b});
    print("xor  {b:0>8}\n", .{a ^ b});
    print("not  {b:0>8}\n", .{~a});
    print("left {b:0>8}\n", .{b << 3});
    print("right{b:0>9}\n", .{a >> 4});
}
