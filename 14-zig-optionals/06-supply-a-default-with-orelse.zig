const std = @import("std");
const print = std.debug.print;

fn firstWord(text: []const u8) ?[]const u8 {
    const end = std.mem.findScalar(u8, text, ' ') orelse return null;
    return text[0..end];
}

fn greet(line: ?[]const u8) void {
    const name = line orelse {
        print("nobody there\n", .{});
        return;
    };
    print("hi {s}\n", .{name});
}

pub fn main() void {
    print("{?s}\n", .{firstWord("open the door")});
    print("{?s}\n", .{firstWord("open")});
    greet(null);
    greet("Ana");
}
