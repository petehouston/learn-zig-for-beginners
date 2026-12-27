const std = @import("std");

pub fn main() void {
    const search: std.Uri.Component = .{ .raw = "tea & honey" };
    std.debug.print("http://127.0.0.1:8080/search?q={f}\n", .{
        std.fmt.alt(search, .formatEscaped),
    });
}
