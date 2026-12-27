const std = @import("std");
const print = std.debug.print;

const Command = union(enum) {
    move: struct { x: i32, y: i32 },
    say: []const u8,
    wait: u32,
    stop,
};

const Robot = struct {
    x: i32 = 0,
    y: i32 = 0,

    fn run(robot: *Robot, commands: []const Command) void {
        for (commands) |command| switch (command) {
            .move => |step| {
                robot.x += step.x;
                robot.y += step.y;
                print("at {d},{d}\n", .{ robot.x, robot.y });
            },
            .say => |text| print("\"{s}\"\n", .{text}),
            .wait => |seconds| print("wait {d}s\n", .{seconds}),
            .stop => return print("stopped\n", .{}),
        };
    }
};

pub fn main() void {
    var robot: Robot = .{};
    robot.run(&.{
        .{ .move = .{ .x = 2, .y = 0 } },
        .{ .say = "hello" },
        .{ .move = .{ .x = 0, .y = -3 } },
        .{ .wait = 5 },
        .stop,
        .{ .say = "never said" },
    });
}
