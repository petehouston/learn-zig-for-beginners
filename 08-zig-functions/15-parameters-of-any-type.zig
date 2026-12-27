const std = @import("std");
const print = std.debug.print;

fn twice(value: anytype) @TypeOf(value) {
    return value + value;
}

pub fn main() void {
    print("{d}\n", .{twice(@as(u8, 21))});
    print("{d}\n", .{twice(@as(f32, 1.25))});
}
