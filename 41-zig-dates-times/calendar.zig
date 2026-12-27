const std = @import("std");
const epoch = std.time.epoch;

const Weekday = enum { thursday, friday, saturday, sunday, monday, tuesday, wednesday };

const Date = struct {
    year: u16,
    month: u4,
    day: u5,

    fn parse(text: []const u8) !Date {
        if (text.len != 10 or text[4] != '-' or text[7] != '-') return error.BadFormat;
        const date: Date = .{
            .year = try std.fmt.parseInt(u16, text[0..4], 10),
            .month = try std.fmt.parseInt(u4, text[5..7], 10),
            .day = try std.fmt.parseInt(u5, text[8..10], 10),
        };
        if (date.year < 1970 or date.month < 1 or date.month > 12) return error.OutOfRange;
        if (date.day < 1 or date.day > epoch.getDaysInMonth(date.year, @fromBackingInt(date.month))) {
            return error.OutOfRange;
        }
        return date;
    }

    /// Days since January 1, 1970.
    fn toDays(self: Date) u32 {
        var days: u32 = 0;
        for (1970..self.year) |year| days += epoch.getDaysInYear(@intCast(year));
        for (1..self.month) |month| days += epoch.getDaysInMonth(self.year, @fromBackingInt(@intCast(month)));
        return days + self.day - 1;
    }

    fn fromDays(days: u32) Date {
        const year = (epoch.EpochDay{ .day = @intCast(days) }).calculateYearDay();
        const month = year.calculateMonthDay();
        return .{ .year = year.year, .month = month.month.numeric(), .day = month.day_index + 1 };
    }

    fn weekday(self: Date) Weekday {
        return @fromBackingInt(@intCast(self.toDays() % 7));
    }

    pub fn format(self: Date, out: *std.Io.Writer) !void {
        try out.print("{d}-{d:0>2}-{d:0>2}", .{ self.year, self.month, self.day });
    }
};

pub fn main() !void {
    const start = try Date.parse("2026-12-27");
    const summer: Date = try .parse("2027-06-21");

    std.debug.print("{f} is a {t}\n", .{ start, start.weekday() });
    std.debug.print("{d} days until {f}\n", .{ summer.toDays() - start.toDays(), summer });
    std.debug.print("in 90 days it's {f}\n", .{Date.fromDays(start.toDays() + 90)});

    if (Date.parse("2027-02-29")) |_| {} else |err| std.debug.print("2027-02-29: {t}\n", .{err});
}
