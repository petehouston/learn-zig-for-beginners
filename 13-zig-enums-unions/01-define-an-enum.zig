const std = @import("std");
const print = std.debug.print;

const Light = enum { red, yellow, green };

fn mayDrive(light: Light) bool {
    return light == .green;
}

pub fn main() void {
    const now: Light = .red;
    print("{t}: {}\n", .{ now, mayDrive(now) });
    print("{}\n", .{mayDrive(.green)});
}
