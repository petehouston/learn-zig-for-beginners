const std = @import("std");
const print = std.debug.print;

const OrderError = error{ OutOfStock, CardDeclined };

fn order(amount: u32, stock: u32, card_ok: bool) OrderError!u32 {
    if (amount > stock) return error.OutOfStock;
    if (!card_ok) return error.CardDeclined;
    return stock - amount;
}

pub fn main() void {
    print("{!d}\n", .{order(2, 10, true)});
    print("{!d}\n", .{order(20, 10, true)});
    print("{!d}\n", .{order(1, 10, false)});
}
