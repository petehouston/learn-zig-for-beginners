const std = @import("std");

fn readTemperature(text: []const u8) !i32 {
    if (text.len == 0) return error.SensorSilent;
    return std.fmt.parseInt(i32, text, 10);
}

fn checkRoom(text: []const u8) !void {
    const degrees = try readTemperature(text);
    std.debug.print("{d} degrees\n", .{degrees});
}

pub fn main() !void {
    try checkRoom("21");
    try checkRoom("");
}
