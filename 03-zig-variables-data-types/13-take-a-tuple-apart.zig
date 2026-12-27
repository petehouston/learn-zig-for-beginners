const std = @import("std");
const print = std.debug.print;

fn divide(a: u32, b: u32) struct { u32, u32 } {
    return .{ a / b, a % b };
}

pub fn main() void {
    const quotient, const rest = divide(17, 5);
    print("{d} rest {d}\n", .{ quotient, rest });

    _, const only_rest = divide(20, 6);
    print("rest {d}\n", .{only_rest});

    var x: u32 = 1;
    var y: u32 = 2;
    x, y = .{ y, x };
    print("x {d}, y {d}\n", .{ x, y });

    const red, const green, const blue = [_]u8{ 200, 120, 40 };
    print("{d} {d} {d}\n", .{ red, green, blue });
}
