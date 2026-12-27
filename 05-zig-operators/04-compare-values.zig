const std = @import("std");
const print = std.debug.print;

const Color = enum { red, green };

pub fn main() void {
    const speed: u32 = 54;
    print("{} {} {}\n", .{ speed > 50, speed <= 50, speed != 54 });

    const small: i8 = -1;
    const large: u32 = 4_000_000_000;
    print("-1 is smaller: {}\n", .{small < large});

    const light: Color = .green;
    print("green: {}\n", .{light == .green});

    const a = "zig";
    const b = [_]u8{ 'z', 'i', 'g' };
    print("same text: {}\n", .{std.mem.eql(u8, a, &b)});
}
