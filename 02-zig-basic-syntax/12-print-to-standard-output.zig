const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var buffer: [1024]u8 = undefined;
    var file_writer = std.Io.File.stdout().writer(init.io, &buffer);
    const out = &file_writer.interface;

    try out.print("{s},{d}\n", .{ "apples", 12 });
    try out.print("{s},{d}\n", .{ "pears", 7 });
    try out.flush();
}
