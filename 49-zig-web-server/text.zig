const std = @import("std");

/// Writes `text` so that a browser shows it and never runs it.
pub fn writeEscaped(out: *std.Io.Writer, text: []const u8) !void {
    for (text) |char| switch (char) {
        '<' => try out.writeAll("&lt;"),
        '>' => try out.writeAll("&gt;"),
        '&' => try out.writeAll("&amp;"),
        '"' => try out.writeAll("&quot;"),
        '\'' => try out.writeAll("&#39;"),
        else => try out.writeByte(char),
    };
}

/// Only plain names such as "style.css" are allowed.
pub fn isSafeName(name: []const u8) bool {
    if (name.len == 0 or name[0] == '.') return false;
    for (name) |char| {
        if (!std.ascii.isAlphanumeric(char) and std.mem.findScalar(u8, "-_.", char) == null) return false;
    }
    return true;
}

/// Finds a field in "name=Mia&text=Hi+there" and decodes it in place.
pub fn formField(body: []u8, name: []const u8) ?[]u8 {
    var rest = body;
    while (rest.len > 0) {
        const end = std.mem.findScalar(u8, rest, '&') orelse rest.len;
        const pair = rest[0..end];
        rest = rest[@min(end + 1, rest.len)..];

        const equals = std.mem.findScalar(u8, pair, '=') orelse continue;
        if (!std.mem.eql(u8, pair[0..equals], name)) continue;

        const value = pair[equals + 1 ..];
        std.mem.replaceScalar(u8, value, '+', ' ');
        return std.Uri.percentDecodeInPlace(value);
    }
    return null;
}

const testing = std.testing;

test writeEscaped {
    var buffer: [64]u8 = undefined;
    var out: std.Io.Writer = .fixed(&buffer);
    try writeEscaped(&out, "<b>Tom & Mia</b>");
    try testing.expectEqualStrings("&lt;b&gt;Tom &amp; Mia&lt;/b&gt;", out.buffered());
}

test isSafeName {
    try testing.expect(isSafeName("style.css"));
    try testing.expect(!isSafeName("../secret.txt"));
    try testing.expect(!isSafeName(".env"));
    try testing.expect(!isSafeName(""));
}

test formField {
    var body = "name=Mia&text=Hi+there%21".*;
    try testing.expectEqualStrings("Hi there!", formField(&body, "text").?);
    try testing.expectEqualStrings("Mia", formField(&body, "name").?);
    try testing.expectEqual(null, formField(&body, "city"));
}
