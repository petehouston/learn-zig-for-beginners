const std = @import("std");

fn loadConfig(io: std.Io, name: []const u8, buffer: []u8) ![]const u8 {
    return std.Io.Dir.cwd().readFile(io, name, buffer) catch |err| switch (err) {
        error.FileNotFound => "color = auto",
        else => |other| return other,
    };
}

pub fn main(init: std.process.Init) !void {
    var buffer: [1024]u8 = undefined;
    const config = try loadConfig(init.io, "demo.conf", &buffer);
    std.debug.print("{s}\n", .{config});
}
