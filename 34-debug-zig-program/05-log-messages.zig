const std = @import("std");

pub const std_options: std.Options = .{ .logFn = write };

fn write(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) void {
    const prefix = "[" ++ comptime level.asText() ++ "] " ++ @tagName(scope) ++ ": ";
    std.debug.print(prefix ++ format ++ "\n", args);
}

pub fn main() void {
    std.log.scoped(.mail).warn("queue has {d} messages", .{40});
}
