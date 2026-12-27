const std = @import("std");
const c = @import("stats");

pub fn main() !void {
    const values = [_]c_int{ 4, 11, 6 };
    var result: c.Stats = undefined;
    if (c.stats_calculate(&values, values.len, &result) != 0) return error.NoValues;

    std.debug.print("average {d}, largest {d}\n", .{ result.average, result.largest });
}
