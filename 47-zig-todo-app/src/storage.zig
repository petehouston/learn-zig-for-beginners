const std = @import("std");
const Io = std.Io;
const Task = @import("list.zig").Task;
const List = @import("list.zig").List;

pub fn load(io: Io, arena: std.mem.Allocator, dir: Io.Dir, path: []const u8) !List {
    const text = dir.readFileAlloc(io, path, arena, .limited(8 * 1024 * 1024)) catch |err| switch (err) {
        error.FileNotFound => return .{},
        else => return err,
    };
    const tasks = try std.json.parseFromSliceLeaky([]Task, arena, text, .{});

    var list: List = .{};
    try list.tasks.appendSlice(arena, tasks);
    return list;
}

pub fn save(io: Io, dir: Io.Dir, path: []const u8, list: List) !void {
    var atomic = try dir.createFileAtomic(io, path, .{ .replace = true });
    defer atomic.deinit(io);

    var buffer: [4096]u8 = undefined;
    var file_writer = atomic.file.writer(io, &buffer);
    const out = &file_writer.interface;

    try std.json.Stringify.value(list.tasks.items, .{
        .whitespace = .indent_2,
        .emit_null_optional_fields = false,
    }, out);
    try out.writeByte('\n');
    try out.flush();
    try atomic.replace(io);
}

test "save and load" {
    const io = std.testing.io;
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    const gpa = arena.allocator();

    var list = try load(io, gpa, tmp.dir, "todo.json");
    try std.testing.expectEqual(0, list.tasks.items.len);

    _ = try list.add(gpa, "say \"hi\"", "2027-01-15");
    try save(io, tmp.dir, "todo.json", list);

    const again = try load(io, gpa, tmp.dir, "todo.json");
    try std.testing.expectEqualStrings("say \"hi\"", again.tasks.items[0].text);
    try std.testing.expectEqualStrings("2027-01-15", again.tasks.items[0].due.?);
}
