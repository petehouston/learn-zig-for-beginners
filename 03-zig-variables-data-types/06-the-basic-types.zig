const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const letter: u8 = 'A';
    print("{c} {d} {c}\n", .{ letter, letter, letter + 1 });

    const Id = u32;
    const customer: Id = 7001;
    print("{d} is a {s}\n", .{ customer, @typeName(Id) });

    const nothing: void = {};
    print("{} takes {d} bytes\n", .{ nothing, @sizeOf(void) });
}
