const std = @import("std");
const print = std.debug.print;

var verbose = false;

fn say(text: []const u8) void {
    if (verbose) print("{s}\n", .{text});
}

fn checkCarefully() void {
    const before = verbose;
    defer verbose = before;
    verbose = true;
    say("checking every page");
}

pub fn main() void {
    say("not shown");
    checkCarefully();
    say("not shown either");
}
