const std = @import("std");
const print = std.debug.print;

const Liters = u32;
const capacity: Liters = 500;

fn fill(current: Liters, amount: Liters) struct { Liters, Liters } {
    const room = capacity - current;
    const added = @min(room, amount);
    return .{ current + added, amount - added };
}

pub fn main() void {
    var level: Liters = 320;
    const deliveries = [_]Liters{ 90, 60, 75 };

    for (deliveries, 1..) |delivery, day| {
        level, const spilled = fill(level, delivery);
        const full = level == capacity;
        print("day {d}: level {d}, spilled {d}, full: {}\n", .{ day, level, spilled, full });
    }
}
