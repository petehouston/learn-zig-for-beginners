const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    var buffer: [64]u8 = undefined;
    const label = try std.fmt.bufPrint(&buffer, "{s}-{d:0>4}", .{ "invoice", 27 });
    print("{s} ({d} bytes)\n", .{ label, label.len });

    var tiny: [4]u8 = undefined;
    _ = std.fmt.bufPrint(&tiny, "{s}", .{"too long"}) catch |err| {
        print("{t}\n", .{err});
    };
}
