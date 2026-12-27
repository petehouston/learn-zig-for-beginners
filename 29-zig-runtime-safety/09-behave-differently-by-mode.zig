const std = @import("std");
const builtin = @import("builtin");

const careful = switch (builtin.mode) {
    .debug, .safe => true,
    .fast, .small => false,
};

fn check(list: []const u32) void {
    if (!careful) return;
    for (list[1..], list[0 .. list.len - 1]) |b, a| std.debug.assert(a <= b);
}

pub fn main() void {
    check(&.{ 1, 2, 2, 9 });
    std.debug.print("mode {t}, careful {}\n", .{ builtin.mode, careful });
}
