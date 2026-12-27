const std = @import("std");
const print = std.debug.print;

const Numbers = struct {
    parts: std.mem.SplitIterator(u8, .scalar),

    fn init(text: []const u8) Numbers {
        return .{ .parts = std.mem.splitScalar(u8, text, ',') };
    }

    fn next(self: *Numbers) !?i32 {
        const part = self.parts.next() orelse return null;
        return try std.fmt.parseInt(i32, std.mem.trim(u8, part, " "), 10);
    }
};

fn sum(text: []const u8) !i32 {
    var total: i32 = 0;
    var numbers: Numbers = .init(text);
    while (try numbers.next()) |n| total += n;
    return total;
}

pub fn main() void {
    print("{!d}\n", .{sum("4, 8, -2")});
    print("{!d}\n", .{sum("4, eight")});
}
