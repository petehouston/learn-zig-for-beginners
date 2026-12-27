const std = @import("std");
const print = std.debug.print;

const Station = struct {
    name: []const u8,
    next: ?*const Station = null,
};

pub fn main() void {
    const harbor: Station = .{ .name = "Harbor" };
    const market: Station = .{ .name = "Market", .next = &harbor };
    const airport: Station = .{ .name = "Airport", .next = &market };

    var current: ?*const Station = &airport;
    while (current) |station| : (current = station.next) {
        print("{s}\n", .{station.name});
    }

    print("{d} and {d} bytes\n", .{ @sizeOf(*u32), @sizeOf(?*u32) });
    print("{d} and {d} bytes\n", .{ @sizeOf(u32), @sizeOf(?u32) });
}
