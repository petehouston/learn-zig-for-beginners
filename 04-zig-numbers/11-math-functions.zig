const std = @import("std");
const math = std.math;
const print = std.debug.print;

pub fn main() void {
    print("abs    {d}\n", .{@abs(@as(i32, -12))});
    print("min    {d}\n", .{@min(4, 9, 2)});
    print("max    {d}\n", .{@max(4, 9, 2)});
    print("clamp  {d}\n", .{math.clamp(@as(i32, 140), 0, 100)});
    print("sqrt   {d}\n", .{@sqrt(@as(f64, 2))});
    print("isqrt  {d}\n", .{math.sqrt(@as(u32, 30))});
    print("pow    {d}\n", .{math.pow(f64, 1.05, 10)});
    print("powi   {d}\n", .{math.powi(u32, 3, 5) catch 0});
    print("sin    {d:.4}\n", .{@sin(math.pi / 6.0)});
    print("ln     {d:.4}\n", .{@log(@as(f64, 10))});
    print("log10  {d}\n", .{@log10(@as(f64, 1000))});
    print("gcd    {d}\n", .{math.gcd(@as(u32, 84), 36)});
    print("degree {d:.4}\n", .{math.degreesToRadians(@as(f64, 180))});
}
