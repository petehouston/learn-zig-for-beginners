const std = @import("std");
const print = std.debug.print;

const Color = enum { red, blue };
const Paint = union(enum) { red, blue, custom: u24 };

fn length(text: []const u8) usize {
    return text.len;
}

fn answer() anyerror!u32 {
    return 42;
}

pub fn main() !void {
    const array = [_]u8{ 'a', 'b', 'c' };
    print("{d}\n", .{length(&array)});

    const maybe: ?u32 = 7;
    print("{?d} {d}\n", .{ maybe, try answer() });

    const paint: Paint = .blue;
    const color: Color = .red;
    print("{t} {t}\n", .{ paint, color });

    var changeable: u32 = 1;
    const reader: *const u32 = &changeable;
    changeable = 2;
    print("{d}\n", .{reader.*});
}
