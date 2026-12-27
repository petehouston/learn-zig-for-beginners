//! Prints a receipt with a total.

const std = @import("std");
const print = std.debug.print;

const Item = struct {
    name: []const u8,
    cents: u32,
};

const items = [_]Item{
    .{ .name = "bread", .cents = 420 },
    .{ .name = "butter", .cents = 389 },
    .{ .name = "jam", .cents = 510 },
};

/// Prints one line with the price in dollars.
fn printLine(label: []const u8, cents: u32) void {
    print("{s:<10}{d:>4}.{d:0>2}\n", .{ label, cents / 100, cents % 100 });
}

pub fn main() void {
    var total: u32 = 0;
    for (items) |item| {
        printLine(item.name, item.cents);
        total += item.cents;
    }

    const discount = blk: {
        if (total > 1000) break :blk total / 10;
        break :blk 0;
    };

    print("----------------\n", .{});
    printLine("discount", discount);
    printLine("total", total - discount);
}
