const std = @import("std");
const print = std.debug.print;

fn check(name: []const u8, result: bool) bool {
    print("checking {s}\n", .{name});
    return result;
}

pub fn main() void {
    if (check("door", false) and check("window", true)) {
        print("all closed\n", .{});
    }
    if (check("key", true) or check("code", true)) {
        print("open\n", .{});
    }
    print("{}\n", .{!false});
}
