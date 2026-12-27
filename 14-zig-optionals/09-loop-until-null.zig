const std = @import("std");
const print = std.debug.print;

const Countdown = struct {
    left: u32,

    fn next(self: *Countdown) ?u32 {
        if (self.left == 0) return null;
        defer self.left -= 1;
        return self.left;
    }
};

pub fn main() void {
    var countdown: Countdown = .{ .left = 4 };
    while (countdown.next()) |n| {
        print("{d} ", .{n});
    }
    print("\n", .{});
}
