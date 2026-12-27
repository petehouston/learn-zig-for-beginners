const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const greeting: []const u8 = "Good morning";

    print("{s}\n", .{greeting});
    print("{d} bytes\n", .{greeting.len});
    print("{c}\n", .{greeting[0]});
    print("{s}\n", .{greeting[5..]});
    print("{any}\n", .{greeting[0..4]});
}
