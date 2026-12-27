const std = @import("std");
const builtin = @import("builtin");

pub fn main() void {
    const target = builtin.target;
    std.debug.print("{t} on {t}\n", .{ target.os.tag, target.cpu.arch });
}
