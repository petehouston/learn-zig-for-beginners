const std = @import("std");
const print = std.debug.print;

const Day = enum {
    monday,
    tuesday,
    wednesday,
    thursday,
    friday,
    saturday,
    sunday,

    const first: Day = .monday;

    fn isWeekend(day: Day) bool {
        return switch (day) {
            .saturday, .sunday => true,
            else => false,
        };
    }

    fn next(day: Day) Day {
        const count = std.enums.values(Day).len;
        return @fromBackingInt(@intCast((@as(u8, @backingInt(day)) + 1) % count));
    }
};

pub fn main() void {
    const today: Day = .friday;
    const tomorrow = today.next();
    print("{t}: {}\n", .{ tomorrow, tomorrow.isWeekend() });
    print("{t}\n", .{Day.next(.sunday)});
    print("{t}\n", .{Day.first});
}
