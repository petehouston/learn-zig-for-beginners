const std = @import("std");
const print = std.debug.print;

const Style = struct {
    size: u8 = 12,
    bold: bool = false,

    fn withSize(self: Style, size: u8) Style {
        var copy = self;
        copy.size = size;
        return copy;
    }
};

pub fn main() void {
    const text: Style = .{};
    const heading = text.withSize(20);
    print("{d} {d}\n", .{ text.size, heading.size });
}
