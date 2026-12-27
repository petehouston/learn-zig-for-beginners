const std = @import("std");
const builtin = @import("builtin");

const config_file = switch (builtin.target.os.tag) {
    .windows => "settings.ini",
    .macos => "Library/Preferences/demo.plist",
    else => ".config/demo.conf",
};

pub fn main() void {
    std.debug.print("{s}\n", .{config_file});
}
