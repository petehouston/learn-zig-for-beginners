const std = @import("std");
const print = std.debug.print;

fn show(value: u64) void {
    print("{d}\n", .{value});
}

pub fn main() void {
    const small: u8 = 200;
    const medium: u16 = small;
    const signed: i16 = small;
    show(medium);
    show(small);
    print("{d}\n", .{signed});

    const half: f32 = 0.5;
    const precise: f64 = half;
    print("{d}\n", .{precise});

    const limit = 1000;
    const a: u16 = limit;
    const b: f32 = limit;
    print("{d} {d}\n", .{ a, b });
}
