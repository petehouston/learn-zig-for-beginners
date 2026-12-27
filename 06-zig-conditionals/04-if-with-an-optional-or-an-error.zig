const std = @import("std");
const print = std.debug.print;

fn findAge(name: []const u8) ?u32 {
    if (std.mem.eql(u8, name, "Mia")) return 34;
    return null;
}

pub fn main() void {
    if (findAge("Mia")) |age| {
        print("Mia is {d}\n", .{age});
    }

    if (findAge("Tom")) |age| {
        print("Tom is {d}\n", .{age});
    } else {
        print("no Tom here\n", .{});
    }

    if (std.fmt.parseInt(u32, "12x", 10)) |number| {
        print("number {d}\n", .{number});
    } else |err| {
        print("failed: {t}\n", .{err});
    }
}
