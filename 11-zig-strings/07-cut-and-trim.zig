const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const setting = "  color = dark blue  ";

    if (std.mem.cutScalar(u8, setting, '=')) |parts| {
        const key = std.mem.trim(u8, parts[0], " ");
        const value = std.mem.trim(u8, parts[1], " ");
        print("[{s}] [{s}]\n", .{ key, value });
    }

    const path = "photos/2026/beach.jpg";
    if (std.mem.cutPrefix(u8, path, "photos/")) |rest| print("{s}\n", .{rest});
    if (std.mem.cutSuffix(u8, path, ".jpg")) |rest| print("{s}\n", .{rest});
    if (std.mem.cutScalarLast(u8, path, '/')) |parts| print("{s}\n", .{parts[1]});
}
