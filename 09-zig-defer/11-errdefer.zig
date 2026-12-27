const std = @import("std");
const print = std.debug.print;

fn book(seats_free: bool) !void {
    print("reserve hotel\n", .{});
    errdefer print("cancel hotel\n", .{});

    if (!seats_free) return error.FlightFull;
    print("reserve flight\n", .{});
}

pub fn main() void {
    book(true) catch {};
    print("--\n", .{});
    book(false) catch |err| print("no trip: {t}\n", .{err});
}
