const std = @import("std");
const print = std.debug.print;

const Shape = union(enum) {
    circle: f64,
    rectangle: struct { width: f64, height: f64 },
    point,

    fn area(shape: Shape) f64 {
        return switch (shape) {
            .circle => |radius| std.math.pi * radius * radius,
            .rectangle => |r| r.width * r.height,
            .point => 0,
        };
    }
};

pub fn main() void {
    const shapes = [_]Shape{
        .{ .circle = 2 },
        .{ .rectangle = .{ .width = 3, .height = 1.5 } },
        .point,
    };
    for (shapes) |shape| {
        print("{t}: {d:.2}\n", .{ shape, shape.area() });
    }
}
