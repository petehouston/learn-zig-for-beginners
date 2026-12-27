const std = @import("std");
const config = @import("config");

pub fn main() void {
    var buffer: [64]u8 = undefined;
    const word = if (config.loud)
        std.ascii.upperString(&buffer, config.greeting)
    else
        config.greeting;
    std.debug.print("{s} world\n", .{word});
}
