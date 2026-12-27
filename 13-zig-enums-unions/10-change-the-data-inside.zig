const std = @import("std");
const print = std.debug.print;

const Order = union(enum) {
    waiting,
    packed_boxes: u32,
    shipped: []const u8,
};

pub fn main() void {
    var order: Order = .{ .packed_boxes = 2 };

    switch (order) {
        .packed_boxes => |*count| count.* += 1,
        else => {},
    }
    print("{any}\n", .{order});

    order = .{ .shipped = "NO-4471" };
    if (order == .shipped) {
        print("track {s}\n", .{order.shipped});
    }

    const kind = std.meta.activeTag(order);
    print("{t}\n", .{kind});
}
