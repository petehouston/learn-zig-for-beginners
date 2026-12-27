const std = @import("std");

const Status = enum { open, paid };
const Order = struct {
    id: u32,
    status: Status,
    note: ?[]const u8 = null,
    prices: []const f64,
};

pub fn main() void {
    const order: Order = .{ .id = 71, .status = .open, .prices = &.{ 4.5, 12 } };

    std.debug.print("{f}\n", .{std.json.fmt(order, .{})});
    std.debug.print("{f}\n", .{std.json.fmt(order, .{
        .whitespace = .indent_2,
        .emit_null_optional_fields = false,
    })});
}
