const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const text = try std.mem.replaceOwned(u8, gpa, "red car, red bike", "red", "blue");
    defer gpa.free(text);
    print("{s}\n", .{text});

    var buffer: [32]u8 = undefined;
    print("{s}\n", .{std.ascii.upperString(&buffer, "zig 101")});
    print("{s}\n", .{std.ascii.lowerString(&buffer, "SHOUT")});

    var path = "a\\b\\c".*;
    std.mem.replaceScalar(u8, &path, '\\', '/');
    print("{s}\n", .{path});
}
