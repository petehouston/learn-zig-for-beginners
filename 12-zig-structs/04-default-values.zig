const std = @import("std");

const Buffer = struct {
    capacity: u32,
    used: u32,

    const empty: Buffer = .{ .capacity = 0, .used = 0 };
};

pub fn main() void {
    const buffer: Buffer = .empty;
    std.debug.print("{any}\n", .{buffer});
}
