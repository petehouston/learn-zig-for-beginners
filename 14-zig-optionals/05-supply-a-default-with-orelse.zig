const std = @import("std");
const print = std.debug.print;

fn findPort(name: []const u8) ?u16 {
    if (std.mem.eql(u8, name, "web")) return 443;
    if (std.mem.eql(u8, name, "mail")) return 25;
    return null;
}

pub fn main() void {
    print("{d}\n", .{findPort("mail") orelse 8080});
    print("{d}\n", .{findPort("game") orelse 8080});
    print("{d}\n", .{findPort("game") orelse findPort("web") orelse 0});
}
