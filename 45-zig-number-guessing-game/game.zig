const std = @import("std");

pub const Level = enum {
    easy,
    normal,
    hard,

    pub fn max(self: Level) u16 {
        return switch (self) {
            .easy => 20,
            .normal => 100,
            .hard => 1000,
        };
    }

    pub fn guesses(self: Level) u8 {
        return switch (self) {
            .easy => 5,
            .normal => 7,
            .hard => 10,
        };
    }
};

pub const Answer = enum { too_low, too_high, correct, game_over };

pub const Game = struct {
    level: Level,
    secret: u16,
    used: u8 = 0,

    pub fn init(level: Level, random: std.Random) Game {
        return .{
            .level = level,
            .secret = random.intRangeAtMost(u16, 1, level.max()),
        };
    }

    pub fn left(self: Game) u8 {
        return self.level.guesses() - self.used;
    }

    pub fn guess(self: *Game, number: u16) Answer {
        std.debug.assert(self.left() > 0);
        self.used += 1;
        if (number == self.secret) return .correct;
        if (self.left() == 0) return .game_over;
        return if (number < self.secret) .too_low else .too_high;
    }
};

test "answers" {
    var game: Game = .{ .level = .easy, .secret = 12 };
    try std.testing.expectEqual(.too_low, game.guess(5));
    try std.testing.expectEqual(.too_high, game.guess(15));
    try std.testing.expectEqual(.correct, game.guess(12));
    try std.testing.expectEqual(3, game.used);
}

test "the last guess decides" {
    var game: Game = .{ .level = .easy, .secret = 12 };
    for (0..4) |_| _ = game.guess(1);
    try std.testing.expectEqual(1, game.left());
    try std.testing.expectEqual(.game_over, game.guess(1));
}

test "the secret is in range" {
    var prng: std.Random.DefaultPrng = .init(7);
    for (0..1000) |_| {
        const game: Game = .init(.easy, prng.random());
        try std.testing.expect(game.secret >= 1 and game.secret <= 20);
    }
}
