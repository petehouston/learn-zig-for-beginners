const std = @import("std");
const print = std.debug.print;

fn parseAge(text: []const u8) !u8 {
    const age = try std.fmt.parseInt(u8, text, 10);
    if (age > 130) return error.TooOld;
    return age;
}

fn averageAge(a: []const u8, b: []const u8) !u8 {
    const first = try parseAge(a);
    const second = try parseAge(b);
    return (first / 2) + (second / 2);
}

pub fn main() void {
    print("{!d}\n", .{averageAge("30", "40")});
    print("{!d}\n", .{averageAge("30", "forty")});
    print("{!d}\n", .{averageAge("30", "400")});
    print("{!d}\n", .{averageAge("140", "10")});
}
