const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var parts = std.mem.tokenizeScalar(u8, "add 12 30 7", ' ');

    const command = parts.next() orelse return;
    print("command: {s}\n", .{command});

    var sum: u32 = 0;
    while (parts.next()) |part| {
        sum += std.fmt.parseInt(u32, part, 10) catch continue;
    }
    print("sum: {d}\n", .{sum});
}
