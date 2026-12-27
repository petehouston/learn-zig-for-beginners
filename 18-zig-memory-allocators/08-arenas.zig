const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    var arena_state: std.heap.ArenaAllocator = .init(init.gpa);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    var lines: std.ArrayList([]const u8) = .empty;
    for (1..4) |i| {
        const line = try arena.print("line {d}", .{i});
        try lines.append(arena, line);
    }
    const text = try std.mem.join(arena, " | ", lines.items);
    print("{s}\n", .{text});
}
