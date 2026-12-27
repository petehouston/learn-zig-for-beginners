const std = @import("std");
const print = std.debug.print;

fn best(comptime T: type, items: []const T, comptime better: fn (T, T) bool) ?T {
    if (items.len == 0) return null;
    var result = items[0];
    for (items[1..]) |item| {
        if (better(item, result)) result = item;
    }
    return result;
}

const Offer = struct { shop: []const u8, price: u32 };

fn cheaper(a: Offer, b: Offer) bool {
    return a.price < b.price;
}

fn longer(a: []const u8, b: []const u8) bool {
    return a.len > b.len;
}

pub fn main() void {
    const offers = [_]Offer{
        .{ .shop = "North", .price = 80 },
        .{ .shop = "South", .price = 65 },
    };
    if (best(Offer, &offers, cheaper)) |offer| print("{s}\n", .{offer.shop});
    if (best([]const u8, &.{ "fig", "banana" }, longer)) |word| print("{s}\n", .{word});
}
