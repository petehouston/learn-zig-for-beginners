const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const dir = std.Io.Dir.cwd();

    const text = dir.readFileAlloc(init.io, "settings.txt", init.gpa, .limited(4096)) catch |err| switch (err) {
        error.FileNotFound => {
            std.debug.print("No settings yet, using the defaults.\n", .{});
            return;
        },
        error.AccessDenied => {
            std.debug.print("You aren't allowed to read settings.txt.\n", .{});
            return;
        },
        else => return err,
    };
    defer init.gpa.free(text);

    std.debug.print("{s}", .{text});
}
