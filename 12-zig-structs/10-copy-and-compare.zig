const std = @import("std");

const Money = struct {
    cents: u64,

    pub fn format(self: Money, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        try writer.print("${d}.{d:0>2}", .{ self.cents / 100, self.cents % 100 });
    }
};

pub fn main() void {
    const price: Money = .{ .cents = 1905 };
    std.debug.print("{f}\n", .{price});
}
