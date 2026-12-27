const std = @import("std");

fn mean(comptime T: type, items: []const T) f64 {
    switch (@typeInfo(T)) {
        .int, .float => {},
        else => @compileError("mean needs numbers, not " ++ @typeName(T)),
    }
    var total: f64 = 0;
    for (items) |item| {
        total += if (@typeInfo(T) == .float) item else @floatFromInt(item);
    }
    return total / @as(f64, @floatFromInt(items.len));
}

pub fn main() void {
    std.debug.print("{d}\n", .{mean(u32, &.{ 4, 5 })});
    std.debug.print("{d}\n", .{mean(bool, &.{ true, false })});
}
