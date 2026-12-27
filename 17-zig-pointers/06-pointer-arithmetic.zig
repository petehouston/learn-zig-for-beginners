const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const letters = [_]u8{ 'a', 'b', 'c', 'd' };

    var cursor: [*]const u8 = &letters;
    cursor += 2;
    print("{c}\n", .{cursor[0]});

    const start: [*]const u8 = &letters;
    print("{d}\n", .{cursor - start});

    var rest: []const u8 = &letters;
    while (rest.len > 0) : (rest = rest[1..]) {
        print("{c}{d} ", .{ rest[0], rest.len });
    }
    print("\n", .{});
}
