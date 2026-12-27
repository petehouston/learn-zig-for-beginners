const std = @import("std");
const Allocator = std.mem.Allocator;

pub const Task = struct {
    id: u32,
    text: []const u8,
    done: bool = false,
    due: ?[]const u8 = null,
};

pub const List = struct {
    tasks: std.ArrayList(Task) = .empty,

    /// The strings aren't copied and have to stay valid.
    pub fn add(self: *List, arena: Allocator, text: []const u8, due: ?[]const u8) !u32 {
        if (std.mem.trim(u8, text, " \t").len == 0) return error.EmptyText;
        if (due) |date| if (!isDate(date)) return error.BadDate;

        var id: u32 = 1;
        for (self.tasks.items) |task| id = @max(id, task.id + 1);

        try self.tasks.append(arena, .{ .id = id, .text = text, .due = due });
        return id;
    }

    pub fn find(self: *List, id: u32) ?*Task {
        for (self.tasks.items) |*task| if (task.id == id) return task;
        return null;
    }

    pub fn remove(self: *List, id: u32) !void {
        for (self.tasks.items, 0..) |task, i| {
            if (task.id != id) continue;
            _ = self.tasks.orderedRemove(i);
            return;
        }
        return error.NoSuchTask;
    }

    pub fn sort(self: *List) void {
        std.mem.sort(Task, self.tasks.items, {}, isBefore);
    }
};

/// Open tasks first, then by date, then by age.
fn isBefore(_: void, a: Task, b: Task) bool {
    if (a.done != b.done) return !a.done;
    const order = std.mem.order(u8, a.due orelse "9999", b.due orelse "9999");
    if (order != .eq) return order == .lt;
    return a.id < b.id;
}

fn isDate(text: []const u8) bool {
    if (text.len != 10) return false;
    for (text, 0..) |char, i| {
        const good = if (i == 4 or i == 7) char == '-' else std.ascii.isDigit(char);
        if (!good) return false;
    }
    return true;
}

const testing = std.testing;

test "add, find and remove" {
    var arena: std.heap.ArenaAllocator = .init(testing.allocator);
    defer arena.deinit();

    var list: List = .{};
    try testing.expectEqual(1, try list.add(arena.allocator(), "one", null));
    try testing.expectEqual(2, try list.add(arena.allocator(), "two", null));
    try testing.expectEqualStrings("two", list.find(2).?.text);

    try list.remove(1);
    try testing.expectEqual(null, list.find(1));
    try testing.expectError(error.NoSuchTask, list.remove(1));
    try testing.expectEqual(3, try list.add(arena.allocator(), "three", null));
}

test "bad input" {
    var list: List = .{};
    try testing.expectError(error.EmptyText, list.add(testing.allocator, "  ", null));
    try testing.expectError(error.BadDate, list.add(testing.allocator, "x", "tomorrow"));
}

test "order" {
    var arena: std.heap.ArenaAllocator = .init(testing.allocator);
    defer arena.deinit();

    var list: List = .{};
    _ = try list.add(arena.allocator(), "someday", null);
    _ = try list.add(arena.allocator(), "later", "2027-03-01");
    _ = try list.add(arena.allocator(), "soon", "2027-01-15");
    list.find(3).?.done = true;
    list.sort();

    try testing.expectEqualStrings("later", list.tasks.items[0].text);
    try testing.expectEqualStrings("someday", list.tasks.items[1].text);
    try testing.expectEqualStrings("soon", list.tasks.items[2].text);
}
