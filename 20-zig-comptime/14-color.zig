const std = @import("std");

const Rgb = struct { r: u8, g: u8, b: u8 };

fn color(comptime text: []const u8) Rgb {
    if (text.len != 7 or text[0] != '#') {
        @compileError("a color looks like #ff8800, not " ++ text);
    }
    const n = comptime std.fmt.parseInt(u24, text[1..], 16) catch
        @compileError("bad digits in " ++ text);
    return .{ .r = n >> 16, .g = (n >> 8) & 0xff, .b = n & 0xff };
}

const background = color("#1e2a38");
const border = color("#ff88zz");

pub fn main() void {
    std.debug.print("{any} {any}\n", .{ background, border });
}
