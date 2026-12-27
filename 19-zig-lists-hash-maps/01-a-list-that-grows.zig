const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var tasks: std.ArrayList([]const u8) = .empty;
    defer tasks.deinit(gpa);

    try tasks.append(gpa, "buy paint");
    try tasks.append(gpa, "clean brushes");
    try tasks.appendSlice(gpa, &.{ "paint wall", "have a break" });

    print("{d} tasks, first: {s}\n", .{ tasks.items.len, tasks.items[0] });
    for (tasks.items, 1..) |task, i| print("{d}. {s}\n", .{ i, task });
}
