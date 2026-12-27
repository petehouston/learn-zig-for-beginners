const std = @import("std");
const print = std.debug.print;

fn area(width: u32, height: u32) u32 {
    return width * height;
}

pub fn main() void {
    const open = true;
    const size = area(4, 6);
    const ratio: f64 = 1.5;
    const doubled = ratio * 2;

    print("{} {s}\n", .{ open, @typeName(@TypeOf(open)) });
    print("{d} {s}\n", .{ size, @typeName(@TypeOf(size)) });
    print("{d} {s}\n", .{ doubled, @typeName(@TypeOf(doubled)) });
}
