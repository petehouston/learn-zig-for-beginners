const std = @import("std");
const print = std.debug.print;

fn monthlyPayment(cents: i64, yearly_rate: f64, months: u32) i64 {
    const amount: f64 = @floatFromInt(cents);
    const count: f64 = @floatFromInt(months);
    const rate = yearly_rate / 12.0;
    if (rate == 0) return @ceil(amount / count);
    const factor = std.math.pow(f64, 1 + rate, count);
    return @ceil(amount * rate * factor / (factor - 1));
}

fn show(label: []const u8, cents: i64) void {
    const amount = @abs(cents);
    print("{s:<10}{d:>6}.{d:0>2}\n", .{ label, amount / 100, amount % 100 });
}

pub fn main() void {
    const loan: i64 = 1_200_000;
    const payment = monthlyPayment(loan, 0.06, 24);
    show("loan", loan);
    show("payment", payment);
    show("interest", payment * 24 - loan);
}
