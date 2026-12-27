const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const full = try std.mem.concat(gpa, u8, &.{ "Mia", " ", "Berg" });
    defer gpa.free(full);
    print("{s}\n", .{full});

    const list = try std.mem.join(gpa, ", ", &.{ "tea", "milk", "rice" });
    defer gpa.free(list);
    print("{s}\n", .{list});

    const message = try gpa.print("{s} bought {d} things", .{ full, 3 });
    defer gpa.free(message);
    print("{s}\n", .{message});
}
