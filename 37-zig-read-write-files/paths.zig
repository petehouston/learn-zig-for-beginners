const std = @import("std");
const path = std.fs.path;

pub fn main(init: std.process.Init) !void {
    const full = try path.join(init.gpa, &.{ "home", "sam", "report.final.pdf" });
    defer init.gpa.free(full);

    std.debug.print("{s}\n", .{full});
    std.debug.print("{s}\n", .{path.basename(full)});
    std.debug.print("{s}\n", .{path.dirname(full) orelse "."});
    std.debug.print("{s}\n", .{path.extension(full)});
    std.debug.print("{s}\n", .{path.stem(full)});
}
