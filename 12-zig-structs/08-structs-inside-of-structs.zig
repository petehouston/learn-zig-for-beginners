const std = @import("std");
const print = std.debug.print;

const Address = struct { street: []const u8, city: []const u8 };

const Customer = struct {
    name: []const u8,
    address: Address,
    orders: []const u32 = &.{},
};

pub fn main() void {
    const customers = [_]Customer{
        .{
            .name = "Mia",
            .address = .{ .street = "Lake Road 4", .city = "Oslo" },
            .orders = &.{ 1001, 1017 },
        },
        .{
            .name = "Tom",
            .address = .{ .street = "Hill Street 9", .city = "Bergen" },
        },
    };

    for (customers) |customer| {
        print("{s}, {s}, {d} orders\n", .{
            customer.name,
            customer.address.city,
            customer.orders.len,
        });
    }
}
