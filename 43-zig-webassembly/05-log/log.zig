const std = @import("std");

extern "page" fn consoleLog(pointer: [*]const u8, len: usize) void;

fn log(comptime format: []const u8, args: anytype) void {
    var buffer: [512]u8 = undefined;
    const text = std.fmt.bufPrint(&buffer, format, args) catch return consoleLog("too long", 8);
    consoleLog(text.ptr, text.len);
}

pub const panic = std.debug.FullPanic(struct {
    fn onPanic(message: []const u8, _: ?usize) noreturn {
        log("panic: {s}", .{message});
        @trap();
    }
}.onPanic);

export fn third(index: usize) i32 {
    const values = [_]i32{ 7, 8, 9 };
    log("reading {d}", .{index});
    return values[index];
}
