const std = @import("std");
const print = std.debug.print;

const Light = enum { red, yellow, green };

fn next(light: Light) Light {
    return switch (light) {
        .red => .green,
        .green => .yellow,
        .yellow => .red,
    };
}

pub fn main() void {
    var light: Light = .red;
    for (0..4) |_| {
        print("{t} ", .{light});
        light = next(light);
    }
    print("\n", .{});
}
