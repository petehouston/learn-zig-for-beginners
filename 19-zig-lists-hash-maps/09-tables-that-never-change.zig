const std = @import("std");

const extensions: std.StaticStringMap([]const u8) = .initComptime(.{
    .{ ".html", "text/html" },
    .{ ".css", "text/css" },
    .{ ".png", "image/png" },
});

pub fn main() void {
    std.debug.print("{s}\n", .{extensions.get(".css") orelse "unknown"});
    std.debug.print("{s}\n", .{extensions.get(".zip") orelse "unknown"});
}
