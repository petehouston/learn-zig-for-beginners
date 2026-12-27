const std = @import("std");

const Vec2 = @Vector(2, f32);

const Ball = struct {
    position: Vec2 = .{ 0, 10 },
    speed: Vec2 = .{ 3, 0 },

    fn step(ball: *Ball, seconds: f32) void {
        const gravity: Vec2 = .{ 0, -9.8 };
        const dt: Vec2 = @splat(seconds);
        ball.speed += gravity * dt;
        ball.position += ball.speed * dt;
    }
};

pub fn main() void {
    var ball: Ball = .{};
    for (0..3) |_| ball.step(0.1);
    std.debug.print("{d:.2} {d:.2}\n", .{ ball.position[0], ball.position[1] });
}
