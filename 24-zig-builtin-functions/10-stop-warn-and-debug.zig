const std = @import("std");

fn trace(at: std.lang.SourceLocation) void {
    std.debug.print("{s}:{d} in {s}\n", .{ at.file, at.line, at.fn_name });
}

pub fn main() void {
    trace(@src());
}
