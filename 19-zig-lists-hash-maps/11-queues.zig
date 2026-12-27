const std = @import("std");
const print = std.debug.print;

const Job = struct { name: []const u8, due: u32 };

fn earlier(_: void, a: Job, b: Job) std.math.Order {
    return std.math.order(a.due, b.due);
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var jobs: std.PriorityQueue(Job, void, earlier) = .empty;
    defer jobs.deinit(gpa);

    try jobs.push(gpa, .{ .name = "report", .due = 30 });
    try jobs.push(gpa, .{ .name = "call back", .due = 2 });
    try jobs.push(gpa, .{ .name = "invoice", .due = 14 });

    while (jobs.pop()) |job| print("{d}: {s}\n", .{ job.due, job.name });
}
