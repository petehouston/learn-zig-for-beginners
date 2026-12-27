const std = @import("std");

pub fn main() void {
    var stock: u32 = 10;
    stock -= 3;

    if (stock < 8) {
        std.debug.print("order more, only {d} left\n", .{stock});
    }

    {
        const note = "this name exists only in here";
        std.debug.print("{s}\n", .{note});
    }
}
