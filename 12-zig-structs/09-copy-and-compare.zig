const std = @import("std");
const print = std.debug.print;

const Size = struct { width: u32, height: u32 };

pub fn main() void {
    const small: Size = .{ .width = 10, .height = 5 };
    var large = small;
    large.width = 90;

    print("{d} {d}\n", .{ small.width, large.width });
    print("{}\n", .{std.meta.eql(small, large)});
    print("{any}\n", .{large});
}
