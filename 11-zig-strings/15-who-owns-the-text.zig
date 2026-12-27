const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var buffer: [16]u8 = undefined;
    const first = try std.fmt.bufPrint(&buffer, "room {d}", .{1});
    const kept = try gpa.dupe(u8, first);
    defer gpa.free(kept);

    _ = try std.fmt.bufPrint(&buffer, "room {d}", .{2});
    print("first: {s}\n", .{first});
    print("kept: {s}\n", .{kept});
}
