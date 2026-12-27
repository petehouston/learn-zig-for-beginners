const std = @import("std");

fn percent(part: u32, whole: u32) u32 {
    if (whole == 0) @panic("percent of nothing");
    return part * 100 / whole;
}

pub fn main() void {
    std.debug.print("{d}\n", .{percent(1, 4)});
    std.debug.print("{d}\n", .{percent(1, 0)});
}
