const std = @import("std");
const Allocator = std.mem.Allocator;

const Names = struct {
    list: std.ArrayList([]u8) = .empty,

    fn add(names: *Names, gpa: Allocator, name: []const u8) !void {
        const copy = try gpa.dupe(u8, name);
        errdefer gpa.free(copy);
        try names.list.append(gpa, copy);
    }

    fn deinit(names: *Names, gpa: Allocator) void {
        for (names.list.items) |name| gpa.free(name);
        names.list.deinit(gpa);
    }
};

pub fn main(init: std.process.Init) !void {
    var names: Names = .{};
    defer names.deinit(init.gpa);

    try names.add(init.gpa, "Ana");
    try names.add(init.gpa, "Ben");
    for (names.list.items) |name| std.debug.print("{s}\n", .{name});
}
