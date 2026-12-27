const std = @import("std");

fn checkSum(values: []const u32, limit: u32) !u32 {
    var sum: u32 = 0;
    for (values) |value| {
        if (value > limit) {
            @branchHint(.unlikely);
            return error.OverLimit;
        }
        sum += value;
    }
    return sum;
}

pub fn main() void {
    std.debug.print("{!d}\n", .{checkSum(&.{ 5, 10, 15 }, 100)});
}
