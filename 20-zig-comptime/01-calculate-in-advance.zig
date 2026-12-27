const std = @import("std");
const print = std.debug.print;

fn fibonacci(n: u32) u64 {
    var a: u64 = 0;
    var b: u64 = 1;
    for (0..n) |_| {
        const next = a + b;
        a = b;
        b = next;
    }
    return a;
}

const at_compile_time = fibonacci(50);

pub fn main() void {
    print("{d}\n", .{at_compile_time});
    print("{d}\n", .{comptime fibonacci(12)});
    print("{d}\n", .{fibonacci(10)});
}
