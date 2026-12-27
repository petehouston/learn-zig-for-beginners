const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var line: std.Deque([]const u8) = .empty;
    defer line.deinit(gpa);

    try line.pushBack(gpa, "Ana");
    try line.pushBack(gpa, "Ben");
    try line.pushFront(gpa, "Dr. Cho");

    while (line.popFront()) |name| print("{s} ", .{name});
    print("\n", .{});
}
