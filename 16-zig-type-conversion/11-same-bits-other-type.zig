const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const minus_one: i8 = -1;
    const unsigned: u8 = @bitCast(minus_one);
    print("{d}\n", .{unsigned});

    const one: f32 = 1.0;
    const bits: u32 = @bitCast(one);
    print("0x{x}\n", .{bits});

    const bytes: [4]u8 = .{ 0x01, 0x02, 0x03, 0x04 };
    print("{x} {x}\n", .{
        std.mem.readInt(u32, &bytes, .big),
        std.mem.readInt(u32, &bytes, .little),
    });
}
