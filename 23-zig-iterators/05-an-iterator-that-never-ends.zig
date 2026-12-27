const std = @import("std");
const print = std.debug.print;

const Fibonacci = struct {
    a: u64 = 0,
    b: u64 = 1,

    fn next(self: *Fibonacci) u64 {
        const result = self.a;
        self.a = self.b;
        self.b += result;
        return result;
    }
};

pub fn main() void {
    var numbers: Fibonacci = .{};
    while (true) {
        const n = numbers.next();
        if (n > 100) break;
        print("{d} ", .{n});
    }
    print("\n", .{});
}
