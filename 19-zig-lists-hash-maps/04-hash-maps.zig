const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var stock: std.StringHashMapUnmanaged(u32) = .empty;
    defer stock.deinit(gpa);

    try stock.put(gpa, "apples", 12);
    try stock.put(gpa, "pears", 3);
    try stock.put(gpa, "apples", 20);

    print("{d} kinds\n", .{stock.count()});
    print("{?d}\n", .{stock.get("apples")});
    print("{?d}\n", .{stock.get("plums")});
    print("{}\n", .{stock.contains("pears")});

    if (stock.getPtr("pears")) |amount| amount.* -= 1;
    print("{d}\n", .{stock.get("pears") orelse 0});

    const gone = stock.remove("pears");
    print("removed {}, {d} left\n", .{ gone, stock.count() });
}
