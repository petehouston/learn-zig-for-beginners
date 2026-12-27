const std = @import("std");

const Team = struct { name: []const u8, points: []const u32 };

fn lastPoints(team: Team) u32 {
    return team.points[team.points.len - 1];
}

fn report(teams: []const Team) void {
    for (teams) |team| {
        std.debug.print("{s}: {d}\n", .{ team.name, lastPoints(team) });
    }
}

pub fn main() void {
    report(&.{
        .{ .name = "North", .points = &.{ 3, 1 } },
        .{ .name = "South", .points = &.{} },
    });
}
