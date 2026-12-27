const std = @import("std");

const Player = struct { name: []const u8, lives: u32 };

fn hit(player: *Player) void {
    player.lives -= 1;
}

pub fn main() void {
    var player: Player = .{ .name = "Mia", .lives = 3 };
    hit(&player);
    hit(&player);
    std.debug.print("{s} has {d}\n", .{ player.name, player.lives });
}
