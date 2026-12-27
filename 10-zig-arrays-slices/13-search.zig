const std = @import("std");

fn compare(wanted: u32, item: u32) std.math.Order {
    return std.math.order(wanted, item);
}

pub fn main() void {
    const ids = [_]u32{ 3, 8, 15, 21, 42, 77 };
    const found = std.sort.binarySearch(u32, &ids, @as(u32, 42), compare);
    std.debug.print("{?d}\n", .{found});
}
