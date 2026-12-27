const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    for (0..3) |i| {
        defer print(" done {d}\n", .{i});
        if (i == 1) {
            print("skip", .{});
            continue;
        }
        print("work", .{});
    }

    {
        defer print("end of the block\n", .{});
        print("inside\n", .{});
    }
    print("after the block\n", .{});
}
