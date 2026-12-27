const std = @import("std");
const print = std.debug.print;

fn visit(room: u32) !void {
    print("enter {d}\n", .{room});
    defer print("leave {d}\n", .{room});

    if (room == 2) return;
    if (room == 3) return error.Locked;
    print("look around in {d}\n", .{room});
}

pub fn main() void {
    for (1..4) |room| {
        visit(@intCast(room)) catch |err| print("problem: {t}\n", .{err});
    }
}
