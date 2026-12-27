const std = @import("std");
const print = std.debug.print;

var visits: u32 = 0;

fn visit() void {
    visits += 1;
}

fn nextTicket() u32 {
    const state = struct {
        var last: u32 = 100;
    };
    state.last += 1;
    return state.last;
}

pub fn main() void {
    visit();
    visit();
    print("visits {d}\n", .{visits});

    print("ticket {d}\n", .{nextTicket()});
    print("ticket {d}\n", .{nextTicket()});
}
