const std = @import("std");

const Register = packed struct(u32) { on: bool, blink: bool, _: u30 = 0 };

fn enable(register: *volatile Register) void {
    register.* = .{ .on = true, .blink = false };
}

pub fn main() void {
    var fake: Register = .{ .on = false, .blink = false };
    enable(&fake);
    std.debug.print("{}\n", .{fake.on});
}
