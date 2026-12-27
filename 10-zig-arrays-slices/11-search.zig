const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const levels = [_]i32{ 12, 40, 7, 40, 23 };

    print("{?d}\n", .{std.mem.findScalar(i32, &levels, 40)});
    print("{?d}\n", .{std.mem.findScalarLast(i32, &levels, 40)});
    print("{?d}\n", .{std.mem.findScalar(i32, &levels, 99)});
    print("{?d}\n", .{std.mem.find(i32, &levels, &.{ 7, 40 })});
    print("{d}\n", .{std.mem.countScalar(i32, &levels, 40)});
    print("{d} {d}\n", .{ std.mem.min(i32, &levels), std.mem.max(i32, &levels) });
}
