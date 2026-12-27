const std = @import("std");

fn average(comptime T: type, a: T, b: T) T {
    if (@typeInfo(T) != .float) {
        @compileError("average needs a float type, got " ++ @typeName(T));
    }
    return (a + b) / 2;
}

pub fn main() void {
    std.debug.print("{d}\n", .{average(f32, 1, 2)});
    std.debug.print("{d}\n", .{average(u32, 1, 2)});
}
