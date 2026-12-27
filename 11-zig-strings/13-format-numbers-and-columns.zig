const std = @import("std");
const print = std.debug.print;

const Item = struct { name: []const u8, price: f64 };

pub fn main() void {
    const items = [_]Item{
        .{ .name = "coffee", .price = 3.5 },
        .{ .name = "sandwich", .price = 11.25 },
    };
    for (items) |item| {
        print("{s:.<14}{d:>8.2}\n", .{ item.name, item.price });
    }
    print("{s:^22}\n", .{"thank you"});
    print("{d:0>5} {x} {b} {c}\n", .{ 42, 255, 5, 'Z' });
}
