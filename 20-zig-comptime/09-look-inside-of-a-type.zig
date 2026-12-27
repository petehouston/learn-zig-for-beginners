const std = @import("std");
const print = std.debug.print;

fn printFields(value: anytype) void {
    const T = @TypeOf(value);
    inline for (comptime std.meta.fieldNames(T)) |name| {
        const field = @field(value, name);
        const format = if (@TypeOf(field) == []const u8) "{s}" else "{any}";
        print("  {s} = " ++ format ++ "\n", .{ name, field });
    }
}

const Window = struct { title: []const u8, width: u32, resizable: bool };
const Font = struct { family: []const u8, size: f32 };

pub fn main() void {
    print("window\n", .{});
    printFields(Window{ .title = "Editor", .width = 900, .resizable = true });
    print("font\n", .{});
    printFields(Font{ .family = "Inter", .size = 13.5 });
}
