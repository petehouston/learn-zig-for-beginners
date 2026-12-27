const std = @import("std");

const seconds_per_day = 24 * 60 * 60;
const powers = makePowers();

fn makePowers() [6]u32 {
    var list: [6]u32 = undefined;
    var value: u32 = 1;
    for (&list) |*slot| {
        slot.* = value;
        value *= 10;
    }
    return list;
}

pub fn main() void {
    std.debug.print("{d}\n", .{seconds_per_day});
    std.debug.print("{any}\n", .{powers});
}
