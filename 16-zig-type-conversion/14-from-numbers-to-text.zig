const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    var buffer: [32]u8 = undefined;
    const text = try std.fmt.bufPrint(&buffer, "{d}", .{1984});
    print("{s} has {d} digits\n", .{ text, text.len });

    const hex = try std.fmt.bufPrint(buffer[text.len..], "{x:0>8}", .{48879});
    print("{s} {s}\n", .{ text, hex });

    const label = try init.gpa.print("room-{d}", .{12});
    defer init.gpa.free(label);
    print("{s}\n", .{label});

    const fixed = std.fmt.comptimePrint("v{d}.{d}", .{ 2, 5 });
    print("{s}\n", .{fixed});
}
