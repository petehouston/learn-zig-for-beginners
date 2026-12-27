const std = @import("std");
const print = std.debug.print;

fn divide(a: u32, b: u32) !u32 {
    if (b == 0) return error.DivisionByZero;
    return a / b;
}

pub fn main() void {
    if (divide(20, 4)) |result| {
        print("result {d}\n", .{result});
    } else |err| {
        print("failed: {t}\n", .{err});
    }

    const safe = divide(20, 0) catch 0;
    print("safe {d}\n", .{safe});
}
