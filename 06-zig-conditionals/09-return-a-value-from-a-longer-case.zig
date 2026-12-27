const std = @import("std");
const print = std.debug.print;

const Plan = enum { free, team, company };

fn monthlyPrice(plan: Plan, people: u32) u32 {
    return switch (plan) {
        .free => 0,
        .team => people * 8,
        .company => price: {
            const base: u32 = 200;
            if (people <= 50) break :price base;
            break :price base + (people - 50) * 5;
        },
    };
}

pub fn main() void {
    print("{d}\n", .{monthlyPrice(.free, 3)});
    print("{d}\n", .{monthlyPrice(.team, 12)});
    print("{d}\n", .{monthlyPrice(.company, 80)});
}
