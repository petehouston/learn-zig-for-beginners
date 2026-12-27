const std = @import("std");
const print = std.debug.print;

fn parsePair(text: []const u8) ?struct { u32, u32 } {
    const left, const right = std.mem.cutScalar(u8, text, 'x') orelse return null;
    const a = std.fmt.parseInt(u32, left, 10) catch return null;
    const b = std.fmt.parseInt(u32, right, 10) catch return null;
    return .{ a, b };
}

pub fn main() void {
    for ([_][]const u8{ "80x24", "80", "80xtall" }) |text| {
        if (parsePair(text)) |size| {
            print("{d} wide, {d} high\n", .{ size[0], size[1] });
        } else {
            print("'{s}' is not a size\n", .{text});
        }
    }
}
