const std = @import("std");
const print = std.debug.print;

fn describe(text: []const u8) void {
    const number = std.fmt.parseInt(u8, text, 10) catch |err| switch (err) {
        error.InvalidCharacter => {
            print("'{s}' is not a number\n", .{text});
            return;
        },
        error.Overflow => {
            print("{s} is too large, the limit is 255\n", .{text});
            return;
        },
    };
    print("{d} is fine\n", .{number});
}

pub fn main() void {
    describe("12");
    describe("1o0");
    describe("4000");
}
