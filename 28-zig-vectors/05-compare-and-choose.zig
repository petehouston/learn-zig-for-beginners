const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const heat: @Vector(4, i32) = .{ 18, 31, 25, 40 };
    const limit: @Vector(4, i32) = @splat(30);

    const too_hot = heat > limit;
    print("{any}\n", .{too_hot});
    print("any {}, all {}\n", .{ @reduce(.Or, too_hot), @reduce(.And, too_hot) });

    const capped = @select(i32, too_hot, limit, heat);
    print("{any}\n", .{capped});
    print("{any}\n", .{@min(heat, limit)});

    const mask: u4 = @bitCast(too_hot);
    print("{d} of 4\n", .{@popCount(mask)});
}
