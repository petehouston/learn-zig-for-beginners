const std = @import("std");
const print = std.debug.print;

const Contact = struct { name: []const u8, phone: ?[]const u8 = null };

fn show(contact: Contact) void {
    if (contact.phone) |phone| {
        print("{s}: {s}, {d} digits\n", .{ contact.name, phone, phone.len });
    } else {
        print("{s}: no phone\n", .{contact.name});
    }
}

pub fn main() void {
    show(.{ .name = "Mia", .phone = "5550142" });
    show(.{ .name = "Tom" });
}
