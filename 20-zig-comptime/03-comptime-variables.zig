const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    comptime var step = 1;
    print("{d}\n", .{step});
    step *= 10;
    print("{d}\n", .{step});

    const text = comptime blk: {
        var result: []const u8 = "";
        for (1..5) |i| {
            result = result ++ std.fmt.comptimePrint("[{d}]", .{i});
        }
        break :blk result;
    };
    print("{s}\n", .{text});
}
