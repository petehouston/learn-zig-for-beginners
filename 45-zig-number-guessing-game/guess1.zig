const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const secret: u8 = 60; // for now

    var buffer: [256]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &buffer);
    const in = &stdin.interface;

    std.debug.print("I'm thinking of a number from 1 to 100.\n", .{});

    while (true) {
        std.debug.print("Your guess: ", .{});
        const line = try in.takeDelimiter('\n') orelse return;
        const guess = try std.fmt.parseInt(u8, std.mem.trim(u8, line, " \t\r"), 10);

        if (guess < secret) {
            std.debug.print("Too low.\n", .{});
        } else if (guess > secret) {
            std.debug.print("Too high.\n", .{});
        } else {
            std.debug.print("That's it!\n", .{});
            break;
        }
    }
}
