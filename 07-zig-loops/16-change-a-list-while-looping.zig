const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var stock: std.ArrayList(u32) = .empty;
    defer stock.deinit(gpa);
    try stock.appendSlice(gpa, &.{ 4, 0, 0, 7, 0, 2 });

    var i: usize = 0;
    while (i < stock.items.len) {
        if (stock.items[i] == 0) {
            _ = stock.orderedRemove(i);
        } else {
            i += 1;
        }
    }
    std.debug.print("{any}\n", .{stock.items});
}
