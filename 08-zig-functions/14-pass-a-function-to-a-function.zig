const std = @import("std");

pub fn main() void {
    var words = [_][]const u8{ "banana", "fig", "apple" };

    std.mem.sort([]const u8, &words, {}, struct {
        fn shorter(_: void, a: []const u8, b: []const u8) bool {
            return a.len < b.len;
        }
    }.shorter);

    for (words) |word| std.debug.print("{s} ", .{word});
    std.debug.print("\n", .{});
}
