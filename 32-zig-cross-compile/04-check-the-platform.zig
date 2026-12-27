const std = @import("std");
const builtin = @import("builtin");

const is_windows = builtin.target.os.tag == .windows;

const home_variable = if (is_windows) "USERPROFILE" else "HOME";

const clear_command = switch (builtin.target.os.tag) {
    .windows => "cls",
    .linux, .macos => "clear",
    else => @compileError("this program supports Windows, Linux and macOS"),
};

pub fn main() void {
    std.debug.print("{s} {s}\n", .{ home_variable, clear_command });
    std.debug.print("paths use '{c}'\n", .{std.fs.path.sep});
    std.debug.print("{d} bits\n", .{@bitSizeOf(usize)});
}
