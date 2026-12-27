const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var middle_name: ?[]const u8 = null;
    print("{?s}\n", .{middle_name});

    middle_name = "Rose";
    print("{?s}\n", .{middle_name});

    const age: ?u32 = 34;
    print("{?d}\n", .{age});
}
