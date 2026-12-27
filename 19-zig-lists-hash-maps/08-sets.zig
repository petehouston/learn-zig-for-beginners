const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    var seen: std.AutoHashMapUnmanaged(u32, void) = .empty;
    defer seen.deinit(gpa);

    for ([_]u32{ 4, 8, 4, 15, 8 }) |id| {
        const entry = try seen.getOrPut(gpa, id);
        if (entry.found_existing) {
            print("{d} again\n", .{id});
        }
    }
    print("{d} different ones\n", .{seen.count()});
}
