const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const steps = [_][]const u8{ "unpack", "configure", "start" };

    var i = steps.len;
    while (i > 0) {
        i -= 1;
        print("undo {s}\n", .{steps[i]});
    }
}
