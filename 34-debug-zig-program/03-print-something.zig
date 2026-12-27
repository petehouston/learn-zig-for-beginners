const std = @import("std");
const print = std.debug.print;

const Order = struct { id: u32, items: []const []const u8, paid: bool };

pub fn main() void {
    const order: Order = .{ .id = 7, .items = &.{ "tea", "milk" }, .paid = false };

    print("{any}\n", .{order.paid});
    print("id={d} paid={}\n", .{ order.id, order.paid });
    for (order.items, 0..) |item, i| print("items[{d}]='{s}'\n", .{ i, item });
    print("{s}\n", .{@typeName(@TypeOf(order.items))});
    std.debug.dumpHex("tea\n\x00");
}
