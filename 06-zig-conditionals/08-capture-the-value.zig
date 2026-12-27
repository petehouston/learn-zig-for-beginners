const std = @import("std");
const print = std.debug.print;

fn respond(code: u16) void {
    switch (code) {
        200 => print("fine\n", .{}),
        301, 302, 308 => |c| print("moved ({d})\n", .{c}),
        400...499 => |c| {
            const number = c - 400;
            print("your mistake, number {d}\n", .{number});
        },
        500...599 => print("server trouble\n", .{}),
        else => |c| print("what is {d}?\n", .{c}),
    }
}

pub fn main() void {
    respond(200);
    respond(302);
    respond(404);
    respond(503);
    respond(700);
}
