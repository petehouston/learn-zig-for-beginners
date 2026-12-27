const std = @import("std");

const Settings = struct {
    theme: []const u8 = "light",
    font_size: u8 = 14,
};

fn load(io: std.Io, arena: std.mem.Allocator, dir: std.Io.Dir) !Settings {
    const text = dir.readFileAlloc(io, "settings.json", arena, .limited(64 * 1024)) catch |err| switch (err) {
        error.FileNotFound => return .{},
        else => return err,
    };
    return std.json.parseFromSliceLeaky(Settings, arena, text, .{});
}

fn save(io: std.Io, dir: std.Io.Dir, settings: Settings) !void {
    const file = try dir.createFile(io, "settings.json", .{});
    defer file.close(io);
    var buffer: [1024]u8 = undefined;
    var file_writer = file.writer(io, &buffer);
    const out = &file_writer.interface;
    try std.json.Stringify.value(settings, .{ .whitespace = .indent_2 }, out);
    try out.writeByte('\n');
    try out.flush();
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const dir = std.Io.Dir.cwd();

    var settings = try load(init.io, arena, dir);
    settings.font_size += 2;
    try save(init.io, dir, settings);

    const again = try load(init.io, arena, dir);
    std.debug.print("{s} {d}\n", .{ again.theme, again.font_size });
}
