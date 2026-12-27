const std = @import("std");
const print = std.debug.print;

const Size = enum { small, medium, large };

pub fn main() void {
    const size: Size = .medium;
    const name: []const u8 = @tagName(size);
    print("{s}, {d} letters\n", .{ name, name.len });

    print("{?t}\n", .{std.meta.stringToEnum(Size, "large")});
    print("{?t}\n", .{std.meta.stringToEnum(Size, "huge")});

    for (std.enums.values(Size)) |value| {
        print("{t} ", .{value});
    }
    print("\n", .{});
}
