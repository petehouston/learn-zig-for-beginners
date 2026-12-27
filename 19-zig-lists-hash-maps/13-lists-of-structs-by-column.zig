const std = @import("std");

const Tree = struct { height: f32, age: u16, name: []const u8 };

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var forest: std.MultiArrayList(Tree) = .empty;
    defer forest.deinit(gpa);
    try forest.append(gpa, .{ .height = 12.5, .age = 40, .name = "oak" });
    try forest.append(gpa, .{ .height = 30, .age = 90, .name = "fir" });

    var total: f32 = 0;
    for (forest.items(.height)) |height| total += height;
    std.debug.print("{d} {s}\n", .{ total, forest.get(1).name });
}
