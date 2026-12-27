const std = @import("std");
const Counter = @import("Counter.zig");

pub fn main() void {
    var tens: Counter = .init(10);
    _ = tens.next();
    std.debug.print("{d}\n", .{tens.next()});
}
