const std = @import("std");

const Settings = struct { theme: []const u8, font_size: u8 = 14 };

fn load(gpa: std.mem.Allocator, text: []const u8, options: std.json.ParseOptions) void {
    const parsed = std.json.parseFromSlice(Settings, gpa, text, options) catch |err| {
        std.debug.print("{t}\n", .{err});
        return;
    };
    defer parsed.deinit();
    std.debug.print("{s} {d}\n", .{ parsed.value.theme, parsed.value.font_size });
}

pub fn main(init: std.process.Init) void {
    const extra = "{\"theme\": \"dark\", \"beta\": true}";
    load(init.gpa, extra, .{});
    load(init.gpa, extra, .{ .ignore_unknown_fields = true });
    load(init.gpa, "{\"font_size\": 16}", .{});
    load(init.gpa, "{\"theme\": \"dark\", \"font_size\": 300}", .{});
    load(init.gpa, "{\"theme\": \"dark\",}", .{});
}
