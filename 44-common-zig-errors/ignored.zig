const std = @import("std");

pub fn main(init: std.process.Init) void {
    std.Io.Dir.cwd().deleteFile(init.io, "old.txt");
}
