const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var ages: std.StringHashMapUnmanaged(u32) = .empty;
    defer {
        var keys = ages.keyIterator();
        while (keys.next()) |key| gpa.free(key.*);
        ages.deinit(gpa);
    }

    var buffer: [16]u8 = undefined;
    for (1..4) |i| {
        const name = try std.fmt.bufPrint(&buffer, "guest{d}", .{i});
        const entry = try ages.getOrPut(gpa, name);
        if (!entry.found_existing) {
            errdefer _ = ages.remove(name);
            entry.key_ptr.* = try gpa.dupe(u8, name);
        }
        entry.value_ptr.* = @intCast(20 + i);
    }
    print("{?d} {?d}\n", .{ ages.get("guest1"), ages.get("guest3") });
}
