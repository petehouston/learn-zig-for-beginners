const std = @import("std");
const Allocator = std.mem.Allocator;

const Player = struct {
    name: []u8,
    scores: []u32,

    fn create(gpa: Allocator, name: []const u8, rounds: usize) !Player {
        if (rounds == 0) return error.NoRounds;

        const own_name = try gpa.dupe(u8, name);
        errdefer gpa.free(own_name);

        const scores = try gpa.alloc(u32, rounds);
        errdefer gpa.free(scores);

        if (rounds > 100) return error.TooManyRounds;
        @memset(scores, 0);
        return .{ .name = own_name, .scores = scores };
    }

    fn destroy(player: Player, gpa: Allocator) void {
        gpa.free(player.scores);
        gpa.free(player.name);
    }
};

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const player = try Player.create(gpa, "Mia", 3);
    defer player.destroy(gpa);
    std.debug.print("{s} {any}\n", .{ player.name, player.scores });

    if (Player.create(gpa, "Tom", 500)) |other| {
        other.destroy(gpa);
    } else |err| {
        std.debug.print("{t}\n", .{err});
    }
}
