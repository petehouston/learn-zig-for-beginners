const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var names = std.mem.tokenizeScalar(u8, "Ana Ben Cho", ' ');
    var marks = std.mem.tokenizeScalar(u8, "12 15", ' ');

    while (names.next()) |name| {
        const mark = marks.next() orelse "missing";
        print("{s}: {s}\n", .{ name, mark });
    }

    names.reset();
    var i: usize = 1;
    while (names.next()) |name| : (i += 1) {
        print("{d}. {s}\n", .{ i, name });
    }
}
