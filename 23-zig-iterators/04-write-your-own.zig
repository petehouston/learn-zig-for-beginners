const std = @import("std");
const print = std.debug.print;

const Steps = struct {
    current: i32,
    end: i32,
    step: i32,

    fn next(self: *Steps) ?i32 {
        if (self.current > self.end) return null;
        defer self.current += self.step;
        return self.current;
    }
};

fn steps(start: i32, end: i32, step: i32) Steps {
    return .{ .current = start, .end = end, .step = step };
}

pub fn main() void {
    var it = steps(0, 100, 25);
    while (it.next()) |n| print("{d} ", .{n});
    print("\n", .{});
}
