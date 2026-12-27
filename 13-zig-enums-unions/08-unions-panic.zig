const std = @import("std");

const Number = union {
    whole: i64,
    fraction: f64,
};

pub fn main() void {
    var n: Number = .{ .whole = 12 };
    std.debug.print("{d}\n", .{n.whole});

    n = .{ .fraction = 0.5 };
    std.debug.print("{d}\n", .{n.fraction});
    std.debug.print("{d}\n", .{n.whole});
}
