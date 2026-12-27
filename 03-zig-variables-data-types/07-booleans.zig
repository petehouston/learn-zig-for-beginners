const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const age: u8 = 17;
    const has_ticket = true;

    const adult = age >= 18;
    print("adult: {}\n", .{adult});
    print("may enter: {}\n", .{adult and has_ticket});
    print("not adult: {}\n", .{!adult});
    print("as a number: {d}\n", .{@intFromBool(has_ticket)});
}
