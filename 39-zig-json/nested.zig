const std = @import("std");

const Status = enum { open, paid, canceled };

const Order = struct {
    id: u32,
    status: Status,
    customer: struct {
        name: []const u8,
        email: ?[]const u8 = null,
    },
    items: []const struct { sku: []const u8, count: u8 = 1 },
};

pub fn main(init: std.process.Init) !void {
    const text =
        \\[{"id": 71, "status": "paid",
        \\  "customer": {"name": "Mia"},
        \\  "items": [{"sku": "TEA-1", "count": 2}, {"sku": "CUP-4"}]}]
    ;
    const parsed = try std.json.parseFromSlice([]const Order, init.gpa, text, .{});
    defer parsed.deinit();

    for (parsed.value) |order| {
        std.debug.print("{d} {t} {s} {s}\n", .{
            order.id, order.status, order.customer.name, order.customer.email orelse "no email",
        });
        for (order.items) |item| std.debug.print("  {d} x {s}\n", .{ item.count, item.sku });
    }
}
