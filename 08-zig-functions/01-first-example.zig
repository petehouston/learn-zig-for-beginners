const std = @import("std");
const print = std.debug.print;

fn area(width: u32, height: u32) u32 {
    return width * height;
}

pub fn main() void {
    const kitchen = area(4, 3);
    print("kitchen: {d}\n", .{kitchen});
    print("hall: {d}\n", .{area(2, 6)});
}
