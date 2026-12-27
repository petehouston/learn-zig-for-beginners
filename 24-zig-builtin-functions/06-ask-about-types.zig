const std = @import("std");

fn IndexFor(comptime length: usize) type {
    return @Int(.unsigned, std.math.log2_int_ceil(usize, length));
}

pub fn main() void {
    std.debug.print("{s}\n", .{@typeName(IndexFor(100))});
    std.debug.print("{s}\n", .{@typeName(IndexFor(4096))});
}
