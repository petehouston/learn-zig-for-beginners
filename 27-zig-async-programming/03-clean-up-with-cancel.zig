const std = @import("std");
const Io = std.Io;

fn readTitle(io: Io, gpa: std.mem.Allocator, id: u32) ![]u8 {
    try io.sleep(.fromMilliseconds(5), .awake);
    return gpa.print("title {d}", .{id});
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;

    var task = io.async(readTitle, .{ io, gpa, 7 });
    defer if (task.cancel(io)) |title| gpa.free(title) else |_| {};

    const title = try task.await(io);
    std.debug.print("{s}\n", .{title});
}
