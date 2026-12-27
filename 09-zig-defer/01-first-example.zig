const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("open the shop\n", .{});
    defer print("close the shop\n", .{});

    print("serve a customer\n", .{});
    print("serve another one\n", .{});
}
