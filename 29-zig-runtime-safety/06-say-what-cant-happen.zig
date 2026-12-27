const std = @import("std");
const assert = std.debug.assert;

/// The list must be sorted and must not be empty.
fn median(sorted: []const u32) u32 {
    assert(sorted.len > 0);
    assert(std.sort.isSorted(u32, sorted, {}, std.sort.asc(u32)));
    return sorted[sorted.len / 2];
}

pub fn main() void {
    std.debug.print("{d}\n", .{median(&.{ 3, 8, 20 })});
}
