const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var word = "cold".*;
    word[0] = 'b';
    print("{s}\n", .{word});

    var buffer: [20]u8 = undefined;
    const name = "sam";
    @memcpy(buffer[0..name.len], name);
    buffer[0] = std.ascii.toUpper(buffer[0]);
    const result = buffer[0..name.len];
    print("{s}\n", .{result});
}
