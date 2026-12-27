const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    var in_buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);
    const in = &stdin.interface;

    const name = try gpa.dupe(u8, try in.takeDelimiter('\n') orelse "");
    defer gpa.free(name);

    const city = try gpa.dupe(u8, try in.takeDelimiter('\n') orelse "");
    defer gpa.free(city);

    std.debug.print("{s} lives in {s}\n", .{ name, city });
}
