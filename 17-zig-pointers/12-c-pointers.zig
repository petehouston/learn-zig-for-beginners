const std = @import("std");

fn fromC(text: [*c]const u8) ?[]const u8 {
    if (text == null) return null;
    const terminated: [*:0]const u8 = text;
    return std.mem.span(terminated);
}

pub fn main() void {
    std.debug.print("{?s}\n", .{fromC("from C")});
    std.debug.print("{?s}\n", .{fromC(null)});
}
