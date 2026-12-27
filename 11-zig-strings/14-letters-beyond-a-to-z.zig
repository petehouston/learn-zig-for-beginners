const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    const name = "Zoë";
    print("{d} bytes\n", .{name.len});
    print("{d} characters\n", .{try std.unicode.utf8CountCodepoints(name)});

    const view = try std.unicode.Utf8View.init(name);
    var it = view.iterator();
    while (it.nextCodepointSlice()) |letter| {
        print("{s} is {d} long\n", .{ letter, letter.len });
    }

    print("{}\n", .{std.unicode.utf8ValidateSlice("ok")});
    print("{}\n", .{std.unicode.utf8ValidateSlice("\xff\xfe")});
}
