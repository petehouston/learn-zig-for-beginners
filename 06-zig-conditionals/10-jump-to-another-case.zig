const std = @import("std");
const print = std.debug.print;

const Step = enum { brew, pour, sugar, done };

pub fn main() void {
    const wants_sugar = true;

    order: switch (Step.brew) {
        .brew => {
            print("brew coffee\n", .{});
            continue :order .pour;
        },
        .pour => {
            print("pour it\n", .{});
            continue :order if (wants_sugar) .sugar else .done;
        },
        .sugar => {
            print("add sugar\n", .{});
            continue :order .done;
        },
        .done => print("enjoy\n", .{}),
    }
}
