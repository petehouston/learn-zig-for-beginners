const std = @import("std");
const print = std.debug.print;

fn collect(gpa: std.mem.Allocator, iterator: anytype) ![][]const u8 {
    var list: std.ArrayList([]const u8) = .empty;
    errdefer list.deinit(gpa);
    while (iterator.next()) |item| try list.append(gpa, item);
    return list.toOwnedSlice(gpa);
}

fn before(_: void, a: []const u8, b: []const u8) bool {
    return std.mem.lessThan(u8, a, b);
}

pub fn main(init: std.process.Init) !void {
    var words = std.mem.tokenizeScalar(u8, "pear apple fig", ' ');
    const list = try collect(init.gpa, &words);
    defer init.gpa.free(list);

    std.mem.sort([]const u8, list, {}, before);
    for (list) |word| print("{s} ", .{word});
    print("\n", .{});
}
