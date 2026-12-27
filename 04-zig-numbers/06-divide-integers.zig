const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const apples: u32 = 17;
    print("{d} each, {d} left\n", .{ apples / 5, apples % 5 });

    const t: i32 = -7;
    print("trunc {d}, rem {d}\n", .{ @divTrunc(t, 2), @rem(t, 2) });
    print("floor {d}, mod {d}\n", .{ @divFloor(t, 2), @mod(t, 2) });
    print("ceil  {d}\n", .{@divCeil(t, 2)});
    print("exact {d}\n", .{@divExact(apples + 3, 5)});
}
