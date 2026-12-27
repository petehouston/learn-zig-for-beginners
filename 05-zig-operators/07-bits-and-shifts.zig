const std = @import("std");
const print = std.debug.print;

const can_read: u8 = 1 << 0;
const can_write: u8 = 1 << 1;
const can_delete: u8 = 1 << 2;

pub fn main() void {
    var rights: u8 = can_read | can_write;
    print("start   {b:0>3}\n", .{rights});

    rights |= can_delete;
    print("add     {b:0>3}\n", .{rights});

    rights &= ~can_write;
    print("remove  {b:0>3}\n", .{rights});

    rights ^= can_read;
    print("toggle  {b:0>3}\n", .{rights});

    print("delete allowed: {}\n", .{rights & can_delete != 0});
}
