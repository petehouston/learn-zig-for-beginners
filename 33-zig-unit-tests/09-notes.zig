const std = @import("std");
const Io = std.Io;

fn saveNote(io: Io, dir: Io.Dir, text: []const u8) !void {
    try dir.writeFile(io, .{ .sub_path = "note.txt", .data = text });
}

test saveNote {
    const io = std.testing.io;
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    try saveNote(io, tmp.dir, "water the plants");

    var buffer: [64]u8 = undefined;
    const text = try tmp.dir.readFile(io, "note.txt", &buffer);
    try std.testing.expectEqualStrings("water the plants", text);
}
