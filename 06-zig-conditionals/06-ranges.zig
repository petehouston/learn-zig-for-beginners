const std = @import("std");
const print = std.debug.print;

fn grade(points: u8) u8 {
    return switch (points) {
        90...100 => 'A',
        80...89 => 'B',
        70...79 => 'C',
        0...69 => 'F',
        else => '?',
    };
}

fn kind(c: u8) []const u8 {
    return switch (c) {
        'a'...'z', 'A'...'Z' => "letter",
        '0'...'9' => "digit",
        ' ', '\t', '\n' => "space",
        else => "other",
    };
}

pub fn main() void {
    print("{c} {c} {c}\n", .{ grade(95), grade(80), grade(12) });
    for ("a7 !") |c| print("{s} ", .{kind(c)});
    print("\n", .{});
}
