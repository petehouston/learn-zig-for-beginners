const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var points: std.array_hash_map.String(u32) = .empty;
    defer points.deinit(gpa);
    try points.put(gpa, "Ana", 12);
    try points.put(gpa, "Ben", 31);
    try points.put(gpa, "Cho", 25);

    const ByPoints = struct {
        values: []const u32,
        pub fn lessThan(self: @This(), a: usize, b: usize) bool {
            return self.values[a] > self.values[b];
        }
    };
    points.sort(ByPoints{ .values = points.values() });

    for (points.keys(), points.values()) |name, p| print("{s} {d}\n", .{ name, p });
}
