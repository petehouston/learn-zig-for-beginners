const std = @import("std");

const Event = struct {
    @"error": bool,
    @"created-at": []const u8,
    userName: []const u8,
};

pub fn main(init: std.process.Init) !void {
    const text =
        \\{"error": false, "created-at": "2026-12-01", "userName": "sam"}
    ;
    const parsed = try std.json.parseFromSlice(Event, init.gpa, text, .{});
    defer parsed.deinit();

    const event = parsed.value;
    std.debug.print("{} {s} {s}\n", .{ event.@"error", event.@"created-at", event.userName });
}
