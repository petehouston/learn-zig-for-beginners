const std = @import("std");

fn isLeapYear(year: u32) bool {
    if (year % 400 == 0) return true;
    if (year % 100 == 0) return false;
    return year % 4 == 0;
}

test isLeapYear {
    const cases = [_]struct { u32, bool }{
        .{ 2023, false },
        .{ 2024, true },
        .{ 1900, false },
        .{ 2000, true },
    };
    for (cases) |case| {
        const year, const expected = case;
        errdefer std.debug.print("failed for {d}\n", .{year});
        try std.testing.expectEqual(expected, isLeapYear(year));
    }
}
