const std = @import("std");
const Level = @import("game.zig").Level;

const file_name = "best.json";

pub const Best = struct {
    easy: ?u8 = null,
    normal: ?u8 = null,
    hard: ?u8 = null,

    pub fn load(io: std.Io, dir: std.Io.Dir) Best {
        var buffer: [1024]u8 = undefined;
        const text = dir.readFile(io, file_name, &buffer) catch return .{};
        var memory: [1024]u8 = undefined;
        var fixed: std.heap.BufferFirstAllocator = .init(&memory, std.heap.page_allocator);
        const parsed = std.json.parseFromSlice(Best, fixed.allocator(), text, .{}) catch return .{};
        defer parsed.deinit();
        return parsed.value;
    }

    pub fn save(self: Best, io: std.Io, dir: std.Io.Dir) !void {
        var buffer: [1024]u8 = undefined;
        const text = try std.fmt.bufPrint(&buffer, "{f}\n", .{std.json.fmt(self, .{})});
        try dir.writeFile(io, .{ .sub_path = file_name, .data = text });
    }

    /// Returns true if `used` is a new record.
    pub fn update(self: *Best, level: Level, used: u8) bool {
        const old = switch (level) {
            inline else => |tag| &@field(self, @tagName(tag)),
        };
        if (old.*) |record| if (record <= used) return false;
        old.* = used;
        return true;
    }
};

test "records only get better" {
    var best: Best = .{};
    try std.testing.expect(best.update(.hard, 8));
    try std.testing.expect(!best.update(.hard, 9));
    try std.testing.expect(best.update(.hard, 6));
    try std.testing.expectEqual(6, best.hard);
    try std.testing.expectEqual(null, best.easy);
}

test "save and load" {
    const io = std.testing.io;
    var tmp = std.testing.tmpDir(.{});
    defer tmp.cleanup();

    try std.testing.expectEqual(Best{}, Best.load(io, tmp.dir));
    const best: Best = .{ .normal = 5 };
    try best.save(io, tmp.dir);
    try std.testing.expectEqual(best, Best.load(io, tmp.dir));
}
