const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const seats = [_][4]bool{
        .{ true, true, true, true },
        .{ true, true, false, true },
        .{ false, true, true, true },
    };

    rows: for (seats, 1..) |row, row_number| {
        for (row, 1..) |taken, seat| {
            if (!taken) {
                print("row {d}, seat {d} is free\n", .{ row_number, seat });
                break :rows;
            }
        }
    }
}
