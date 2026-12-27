const std = @import("std");
const Stack = @import("stack.zig").Stack;
const print = std.debug.print;

const Move = struct { from: u8, to: u8 };

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var pages: Stack([]const u8) = .empty;
    defer pages.deinit(gpa);
    try pages.push(gpa, "home");
    try pages.push(gpa, "search");
    try pages.push(gpa, "article");
    _ = pages.pop();
    print("back to {s}\n", .{pages.peek() orelse "nowhere"});

    var moves: Stack(Move) = .empty;
    defer moves.deinit(gpa);
    try moves.push(gpa, .{ .from = 1, .to = 3 });
    while (moves.pop()) |move| print("undo {d} to {d}\n", .{ move.from, move.to });
}
