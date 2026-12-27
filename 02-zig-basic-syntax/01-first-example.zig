const std = @import("std");

const shop_name = "Corner Bakery";

fn total(price: u32, count: u32) u32 {
    return price * count;
}

pub fn main() void {
    const sum = total(3, 4);
    std.debug.print("{s}: {d} dollars\n", .{ shop_name, sum });
}
