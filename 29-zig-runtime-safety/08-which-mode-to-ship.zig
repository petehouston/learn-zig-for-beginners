const std = @import("std");

fn brightness(pixels: []const u8) u64 {
    @setRuntimeSafety(false);
    var total: u64 = 0;
    for (pixels) |p| total += p;
    return total;
}

pub fn main() void {
    const image: [1024]u8 = @splat(3);
    std.debug.print("{d}\n", .{brightness(&image)});
}
