const std = @import("std");

const Player = struct {
    name: []const u8,

    fn greet(self: Player) void {
        std.debug.print("Hi, {s}\n", .{self.name});
    }
};

pub fn main() void {
    const player: Player = .{ .name = "Mia" };
    player.great();
}
