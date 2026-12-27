const std = @import("std");
const print = std.debug.print;

const Topping = enum { cheese, olives, onions, basil };

pub fn main() void {
    var pizza: std.EnumSet(Topping) = .initMany(&.{ .cheese, .onions });
    pizza.insert(.basil);
    pizza.remove(.onions);
    print("olives: {}\n", .{pizza.contains(.olives)});

    var it = pizza.iterator();
    while (it.next()) |topping| print("{t} ", .{topping});
    print("\n", .{});

    const prices: std.EnumArray(Topping, u32) = .init(.{
        .cheese = 150,
        .olives = 80,
        .onions = 50,
        .basil = 60,
    });
    print("{d}\n", .{prices.get(.olives)});
}
