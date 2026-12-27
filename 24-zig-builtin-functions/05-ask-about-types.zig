const std = @import("std");
const print = std.debug.print;

const Point = struct {
    x: f32,
    y: f32,
    pub const zero: Point = .{ .x = 0, .y = 0 };
};

pub fn main() void {
    const p: Point = .zero;
    print("{s}\n", .{@typeName(@TypeOf(p.x))});
    print("{d} bytes, {d} bits\n", .{ @sizeOf(Point), @bitSizeOf(u3) });
    print("alignment {d}\n", .{@alignOf(Point)});
    print("y starts at byte {d}\n", .{@offsetOf(Point, "y")});
    print("{} {}\n", .{ @hasField(Point, "z"), @hasDecl(Point, "zero") });
    print("{d} fields\n", .{@typeInfo(Point).@"struct".field_names.len});
}
