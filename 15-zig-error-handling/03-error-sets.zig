const std = @import("std");

const ReadError = error{ NotFound, NoAccess };
const ParseError = error{ BadFormat, NoAccess };
const LoadError = ReadError || ParseError;

fn load(step: u32) LoadError!void {
    if (step == 1) return error.NotFound;
    if (step == 2) return error.BadFormat;
}

pub fn main() void {
    for (0..3) |step| {
        load(@intCast(step)) catch |err| std.debug.print("{t}\n", .{err});
    }
}
