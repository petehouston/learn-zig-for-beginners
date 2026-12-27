const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var prices: std.array_hash_map.String(u32) = .empty;
    defer prices.deinit(gpa);
    try prices.put(gpa, "tea", 300);
    try prices.put(gpa, "cake", 450);

    var it = prices.iterator();
    while (it.next()) |entry| entry.value_ptr.* += 20;

    for (prices.keys(), prices.values()) |name, price| {
        print("{s} {d}\n", .{ name, price });
    }
}
