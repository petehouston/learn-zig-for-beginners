const std = @import("std");
const print = std.debug.print;

const Circle = struct {
    radius: f64,
    pub fn area(self: Circle) f64 {
        return std.math.pi * self.radius * self.radius;
    }
};

const Square = struct {
    side: f64,
    pub fn area(self: Square) f64 {
        return self.side * self.side;
    }
};

fn totalArea(comptime Shape: type, shapes: []const Shape) f64 {
    if (!@hasDecl(Shape, "area")) {
        @compileError(@typeName(Shape) ++ " has no public function 'area'");
    }
    var total: f64 = 0;
    for (shapes) |shape| total += shape.area();
    return total;
}

pub fn main() void {
    print("{d:.1}\n", .{totalArea(Circle, &.{ .{ .radius = 1 }, .{ .radius = 2 } })});
    print("{d:.1}\n", .{totalArea(Square, &.{ .{ .side = 3 }, .{ .side = 1 } })});
}
