const std = @import("std");
const print = std.debug.print;

const Folder = struct {
    name: []const u8,
    children: []const Folder = &.{},

    const Iterator = struct {
        stack: [16]Entry = undefined,
        len: usize = 0,

        const Entry = struct { folder: *const Folder, depth: usize };

        fn next(it: *Iterator) ?Entry {
            if (it.len == 0) return null;
            it.len -= 1;
            const entry = it.stack[it.len];

            var i = entry.folder.children.len;
            while (i > 0) {
                i -= 1;
                it.push(.{ .folder = &entry.folder.children[i], .depth = entry.depth + 1 });
            }
            return entry;
        }

        fn push(it: *Iterator, entry: Entry) void {
            it.stack[it.len] = entry;
            it.len += 1;
        }
    };

    fn iterator(folder: *const Folder) Iterator {
        var it: Iterator = .{};
        it.push(.{ .folder = folder, .depth = 0 });
        return it;
    }
};

const root: Folder = .{ .name = "home", .children = &.{
    .{ .name = "music", .children = &.{ .{ .name = "jazz" }, .{ .name = "folk" } } },
    .{ .name = "work" },
} };

pub fn main() void {
    var it = root.iterator();
    while (it.next()) |entry| {
        for (0..entry.depth) |_| print("  ", .{});
        print("{s}\n", .{entry.folder.name});
    }
}
