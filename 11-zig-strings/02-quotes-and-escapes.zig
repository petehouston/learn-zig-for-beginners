const std = @import("std");

pub fn main() void {
    std.debug.print("name\tage\nMia\t34\n", .{});
    std.debug.print("a \"quoted\" word and a \\\n", .{});
    std.debug.print("\x5a\x69\x67 costs 0 \u{20ac}\n", .{});
}
