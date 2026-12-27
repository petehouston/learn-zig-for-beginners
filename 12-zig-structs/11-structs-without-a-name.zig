const std = @import("std");
const print = std.debug.print;

fn split(minutes: u32) struct { hours: u32, minutes: u32 } {
    return .{ .hours = minutes / 60, .minutes = minutes % 60 };
}

pub fn main() void {
    const time = split(135);
    print("{d}h {d}m\n", .{ time.hours, time.minutes });

    const origin = .{ .x = 0, .y = 0, .label = "start" };
    print("{s}\n", .{origin.label});

    const pair = .{ "age", 34 };
    print("{s} {d}, {d} fields\n", .{ pair[0], pair[1], pair.len });
}
