const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const prices: @Vector(4, f32) = .{ 10, 20, 30, 40 };
    const amounts: @Vector(4, f32) = .{ 1, 2, 0, 3 };

    const costs = prices * amounts;
    print("{any}\n", .{costs});
    print("{any}\n", .{prices + amounts});
    print("first {d}\n", .{costs[0]});
}
