const std = @import("std");
const print = std.debug.print;
const minInt = std.math.minInt;
const maxInt = std.math.maxInt;

pub fn main() void {
    print("u8   {d} to {d}\n", .{ minInt(u8), maxInt(u8) });
    print("i8   {d} to {d}\n", .{ minInt(i8), maxInt(i8) });
    print("u16  {d} to {d}\n", .{ minInt(u16), maxInt(u16) });
    print("i32  {d} to {d}\n", .{ minInt(i32), maxInt(i32) });
    print("u32  {d} to {d}\n", .{ minInt(u32), maxInt(u32) });
    print("i64  {d} to {d}\n", .{ minInt(i64), maxInt(i64) });
    print("u64  {d} to {d}\n", .{ minInt(u64), maxInt(u64) });
    print("u3   {d} to {d}\n", .{ minInt(u3), maxInt(u3) });
}
