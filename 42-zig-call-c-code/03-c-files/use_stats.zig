const std = @import("std");

const Stats = extern struct {
    average: f64,
    largest: c_int,
};

extern fn stats_calculate(values: [*]const c_int, count: c_int, result: *Stats) c_int;

fn calculate(values: []const c_int) !Stats {
    var result: Stats = undefined;
    const code = stats_calculate(values.ptr, @intCast(values.len), &result);
    if (code != 0) return error.NoValues;
    return result;
}

pub fn main() !void {
    const stats = try calculate(&.{ 4, 11, 6 });
    std.debug.print("average {d}, largest {d}\n", .{ stats.average, stats.largest });

    if (calculate(&.{})) |_| {} else |err| std.debug.print("{t}\n", .{err});
}
