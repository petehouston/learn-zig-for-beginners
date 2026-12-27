const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var names: std.ArrayList([]const u8) = .empty;
    defer names.deinit(gpa);

    try names.append(gpa, "Mia");
    try names.append(gpa, "Tom");
    std.debug.print("{d} names\n", .{names.items.len});
}
