const std = @import("std");

fn History(comptime T: type, comptime size: usize) type {
    if (size == 0) @compileError("a history needs room for at least one value");

    return struct {
        values: [size]T = @splat(0),
        count: usize = 0,

        fn add(self: *@This(), value: T) void {
            self.values[self.count % size] = value;
            self.count += 1;
        }

        fn newest(self: @This()) T {
            return self.values[(self.count - 1) % size];
        }
    };
}

pub fn main() void {
    var speeds: History(u32, 3) = .{};
    for ([_]u32{ 50, 52, 61, 58 }) |s| speeds.add(s);
    std.debug.print("{any}, newest {d}\n", .{ speeds.values, speeds.newest() });
}
