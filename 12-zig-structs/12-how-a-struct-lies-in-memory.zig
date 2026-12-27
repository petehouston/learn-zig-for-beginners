const std = @import("std");
const print = std.debug.print;

const Normal = struct { a: u8, b: u32, c: u8 };
const ForC = extern struct { a: u8, b: u32, c: u8 };

pub fn main() void {
    print("normal {d}\n", .{@sizeOf(Normal)});
    print("extern {d}\n", .{@sizeOf(ForC)});
    print("b is at byte {d}\n", .{@offsetOf(ForC, "b")});
}
