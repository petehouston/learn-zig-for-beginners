const std = @import("std");
const print = std.debug.print;

fn find(text: []const u8, wanted: u8) ?usize {
    const Block = @Vector(16, u8);
    const pattern: Block = @splat(wanted);

    var i: usize = 0;
    while (i + 16 <= text.len) : (i += 16) {
        const block: Block = text[i..][0..16].*;
        const hits: u16 = @bitCast(block == pattern);
        if (hits != 0) return i + @ctz(hits);
    }
    while (i < text.len) : (i += 1) {
        if (text[i] == wanted) return i;
    }
    return null;
}

pub fn main() void {
    const text = "a rather long line of text; with a semicolon in it";
    print("{?d}\n", .{find(text, ';')});
    print("{?d}\n", .{find(text, '#')});
}
