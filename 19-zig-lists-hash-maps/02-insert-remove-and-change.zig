const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var line: std.ArrayList(u8) = .empty;
    defer line.deinit(gpa);
    try line.appendSlice(gpa, "bcdef");

    try line.insert(gpa, 0, 'a');
    print("{s}\n", .{line.items});

    const removed = line.orderedRemove(2);
    print("{s} without {c}\n", .{ line.items, removed });

    _ = line.swapRemove(0);
    print("{s}\n", .{line.items});

    if (line.pop()) |last| print("popped {c}\n", .{last});
    print("{?c}\n", .{line.last()});

    line.items[0] = 'X';
    std.mem.sort(u8, line.items, {}, std.sort.asc(u8));
    print("{s}\n", .{line.items});

    line.clearRetainingCapacity();
    print("{d}\n", .{line.items.len});
}
