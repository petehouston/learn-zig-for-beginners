const std = @import("std");
const print = std.debug.print;

const Clock = struct {
    minutes: u16,

    fn parse(text: []const u8) !Clock {
        const hours, const minutes = std.mem.cutScalar(u8, text, ':') orelse
            return error.MissingColon;
        const h = try std.fmt.parseInt(u16, hours, 10);
        const m = try std.fmt.parseInt(u16, minutes, 10);
        if (h > 23 or m > 59) return error.NoSuchTime;
        return .{ .minutes = h * 60 + m };
    }

    fn toHours(clock: Clock) f32 {
        return @as(f32, @floatFromInt(clock.minutes)) / 60;
    }
};

pub fn main() !void {
    const lunch = try Clock.parse("12:45");
    print("{d} minutes, {d} hours\n", .{ lunch.minutes, lunch.toHours() });
    if (Clock.parse("25:00")) |_| {} else |err| print("{t}\n", .{err});
}
