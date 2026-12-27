const std = @import("std");
const print = std.debug.print;

fn withdraw(balance: u32, amount: u32) void {
    if (amount == 0) return print("nothing to do\n", .{});
    if (amount % 10 != 0) return print("only multiples of 10\n", .{});
    if (amount > balance) return print("not enough money\n", .{});

    print("here is {d}, {d} left\n", .{ amount, balance - amount });
}

pub fn main() void {
    withdraw(100, 0);
    withdraw(100, 35);
    withdraw(100, 200);
    withdraw(100, 60);
}
