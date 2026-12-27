const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const size = 6;

    print("    ", .{});
    for (1..size + 1) |column| print("{d:>4}", .{column});
    print("\n", .{});

    for (1..size + 1) |row| {
        print("{d:>4}", .{row});
        for (1..size + 1) |column| {
            const marker: u8 = if (row == column) '*' else ' ';
            print("{d:>3}{c}", .{ row * column, marker });
        }
        print("\n", .{});
    }
}
