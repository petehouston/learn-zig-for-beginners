const std = @import("std");

fn save() !void {
    return error.DiskFull;
}

pub fn main() void {
    save();
}
