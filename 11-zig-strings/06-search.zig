const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const line = "error: disk /dev/sda1 is full, disk check needed";

    print("{?d}\n", .{std.mem.find(u8, line, "disk")});
    print("{?d}\n", .{std.mem.findLast(u8, line, "disk")});
    print("{?d}\n", .{std.mem.findScalar(u8, line, ':')});
    print("{?d}\n", .{std.mem.findAny(u8, line, ",;")});
    print("{d}\n", .{std.mem.count(u8, line, "disk")});

    if (std.mem.find(u8, line, "warning") == null) {
        print("no warning\n", .{});
    }
}
