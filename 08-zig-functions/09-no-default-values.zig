const std = @import("std");
const print = std.debug.print;

const BoxOptions = struct {
    width: u32 = 10,
    border: u8 = '#',
    title: []const u8 = "",
};

fn drawBox(options: BoxOptions) void {
    for (0..options.width) |_| print("{c}", .{options.border});
    print(" {s}\n", .{options.title});
}

pub fn main() void {
    drawBox(.{});
    drawBox(.{ .title = "Menu" });
    drawBox(.{ .border = '-', .width = 4, .title = "Small" });
}
