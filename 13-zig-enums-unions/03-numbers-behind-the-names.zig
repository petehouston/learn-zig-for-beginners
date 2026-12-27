const std = @import("std");
const print = std.debug.print;

const Status = enum(u16) {
    ok = 200,
    created,
    not_found = 404,
    server_error = 500,
};

pub fn main() void {
    const status: Status = .not_found;
    print("{d}\n", .{@backingInt(status)});
    print("{d}\n", .{@backingInt(Status.created)});

    const known: Status = @fromBackingInt(500);
    print("{t}\n", .{known});

    for ([_]u16{ 200, 299 }) |code| {
        if (std.enums.fromInt(Status, code)) |s| {
            print("{d} is {t}\n", .{ code, s });
        } else {
            print("{d} is unknown\n", .{code});
        }
    }
}
