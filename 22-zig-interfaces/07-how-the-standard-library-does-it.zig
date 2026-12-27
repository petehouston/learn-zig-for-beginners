const std = @import("std");
const print = std.debug.print;

const Button = struct {
    label: []const u8,
    onClick: *const fn (*Button) void,
};

const Light = struct {
    on: bool = false,
    button: Button = .{ .label = "light", .onClick = toggle },

    fn toggle(button: *Button) void {
        const light: *Light = @fieldParentPtr("button", button);
        light.on = !light.on;
    }
};

fn press(button: *Button) void {
    print("press {s}\n", .{button.label});
    button.onClick(button);
}

pub fn main() void {
    var lamp: Light = .{};
    press(&lamp.button);
    print("on: {}\n", .{lamp.on});
}
