const std = @import("std");

extern "c" fn abs(value: c_int) c_int;
extern "c" fn strlen(text: [*:0]const u8) usize;

pub fn main() void {
    std.debug.print("{d}\n", .{abs(-12)});
    std.debug.print("{d}\n", .{strlen("hello")});
}
