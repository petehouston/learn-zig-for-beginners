const std = @import("std");
const Game = @import("game.zig").Game;
const Level = @import("game.zig").Level;
const Best = @import("best.zig").Best;
const input = @import("input.zig");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();

    var buffer: [256]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(io, &buffer);
    const in = &stdin.interface;

    const source: std.Random.IoSource = .{ .io = io };
    var best: Best = .load(io, dir);

    while (true) {
        std.debug.print("Level (easy, normal, hard) or quit: ", .{});
        const word = try input.readLine(in) orelse break;
        if (std.mem.eql(u8, word, "quit")) break;
        const level = std.meta.stringToEnum(Level, word) orelse continue;

        var game: Game = .init(level, source.interface());
        const won = try play(&game, in) orelse break;
        if (won and best.update(level, game.used)) {
            std.debug.print("A new record!\n", .{});
            try best.save(io, dir);
        }
        std.debug.print("\n", .{});
    }
    std.debug.print("\nSee you!\n", .{});
}

/// Returns null if the input ended in the middle of the game.
fn play(game: *Game, in: *std.Io.Reader) !?bool {
    const max = game.level.max();
    std.debug.print("I have a number from 1 to {d}. You have {d} guesses.\n", .{ max, game.left() });

    while (true) {
        const number = try input.askNumber(in, max) orelse return null;
        switch (game.guess(number)) {
            .too_low => std.debug.print("Too low, {d} left.\n", .{game.left()}),
            .too_high => std.debug.print("Too high, {d} left.\n", .{game.left()}),
            .correct => {
                std.debug.print("Yes! You needed {d}.\n", .{game.used});
                return true;
            },
            .game_over => {
                std.debug.print("No guesses left. It was {d}.\n", .{game.secret});
                return false;
            },
        }
    }
}
