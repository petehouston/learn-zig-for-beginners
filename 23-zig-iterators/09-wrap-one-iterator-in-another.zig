const std = @import("std");
const print = std.debug.print;

fn Filter(comptime Inner: type, comptime T: type, comptime keep: fn (T) bool) type {
    return struct {
        inner: Inner,

        pub fn next(self: *@This()) ?T {
            while (self.inner.next()) |item| {
                if (keep(item)) return item;
            }
            return null;
        }
    };
}

fn isNoComment(line: []const u8) bool {
    return line.len > 0 and line[0] != '#';
}

const config =
    \\# colors
    \\text = black
    \\
    \\# sizes
    \\width = 80
;

pub fn main() void {
    const lines = std.mem.splitScalar(u8, config, '\n');
    var useful: Filter(@TypeOf(lines), []const u8, isNoComment) = .{ .inner = lines };

    while (useful.next()) |line| print("{s}\n", .{line});
}
