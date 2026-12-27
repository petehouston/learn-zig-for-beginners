const std = @import("std");
const print = std.debug.print;

const Command = enum { start, stop, status };

fn run(text: []const u8) void {
    const command = std.meta.stringToEnum(Command, text) orelse {
        print("unknown command '{s}'\n", .{text});
        return;
    };
    switch (command) {
        .start => print("starting\n", .{}),
        .stop => print("stopping\n", .{}),
        .status => print("running\n", .{}),
    }
}

pub fn main() void {
    run("start");
    run("status");
    run("dance");
}
