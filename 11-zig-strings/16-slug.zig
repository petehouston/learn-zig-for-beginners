const std = @import("std");

fn slugify(buffer: []u8, title: []const u8) ![]u8 {
    var len: usize = 0;
    for (title) |c| {
        const is_word = std.ascii.isAlphanumeric(c);
        if (!is_word and (len == 0 or buffer[len - 1] == '-')) continue;
        if (len == buffer.len) return error.TitleTooLong;
        buffer[len] = if (is_word) std.ascii.toLower(c) else '-';
        len += 1;
    }
    return buffer[0..std.mem.trimEnd(u8, buffer[0..len], "-").len];
}

pub fn main() !void {
    var buffer: [80]u8 = undefined;
    const titles = [_][]const u8{ "Hello, World!", "  10 Tips & Tricks ", "Zig" };
    for (titles) |title| {
        std.debug.print("{s}\n", .{try slugify(&buffer, title)});
    }
}
