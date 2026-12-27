const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();

    try dir.writeFile(io, .{
        .sub_path = "shopping.txt",
        .data = "milk\nbread\napples\n",
    });

    const text = try dir.readFileAlloc(io, "shopping.txt", init.gpa, .limited(64 * 1024));
    defer init.gpa.free(text);

    std.debug.print("{s}", .{text});
}
