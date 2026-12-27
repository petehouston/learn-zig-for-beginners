const std = @import("std");
const print = std.debug.print;

const SearchOptions = struct {
    min_price: ?u32 = null,
    max_price: ?u32 = null,
};

fn matches(price: u32, options: SearchOptions) bool {
    if (options.min_price) |min| if (price < min) return false;
    if (options.max_price) |max| if (price > max) return false;
    return true;
}

pub fn main() void {
    const prices = [_]u32{ 5, 20, 90 };
    for (prices) |p| if (matches(p, .{ .max_price = 50 })) print("{d} ", .{p});
    print("\n", .{});
    for (prices) |p| if (matches(p, .{})) print("{d} ", .{p});
    print("\n", .{});
}
