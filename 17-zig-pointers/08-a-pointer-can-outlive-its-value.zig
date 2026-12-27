const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var names: std.ArrayList([]const u8) = .empty;
    defer names.deinit(gpa);

    try names.append(gpa, "Mia");
    const before = names.items.ptr;

    const other = try gpa.alloc(u8, 50);
    defer gpa.free(other);
    for (0..100) |_| try names.append(gpa, "guest");

    print("moved: {}\n", .{before != names.items.ptr});
    print("{s}\n", .{names.items[0]});
}
