const std = @import("std");

pub const Match = struct {
    line_number: usize,
    column: usize,
    line: []const u8,
};

pub const Searcher = struct {
    word: []const u8,
    ignore_case: bool,
    lines: std.mem.SplitIterator(u8, .scalar),
    line_number: usize = 0,

    pub fn init(text: []const u8, word: []const u8, ignore_case: bool) Searcher {
        std.debug.assert(word.len > 0);
        return .{
            .word = word,
            .ignore_case = ignore_case,
            .lines = std.mem.splitScalar(u8, text, '\n'),
        };
    }

    /// The next line that contains the word.
    pub fn next(self: *Searcher) ?Match {
        while (self.lines.next()) |raw| {
            self.line_number += 1;
            const line = std.mem.trimEnd(u8, raw, "\r");
            const index = if (self.ignore_case)
                std.ascii.findIgnoreCase(line, self.word)
            else
                std.mem.find(u8, line, self.word);

            if (index) |i| return .{
                .line_number = self.line_number,
                .column = i + 1,
                .line = line,
            };
        }
        return null;
    }
};

/// Text files don't contain a zero byte.
pub fn isBinary(content: []const u8) bool {
    return std.mem.findScalar(u8, content[0..@min(content.len, 1024)], 0) != null;
}

const testing = std.testing;

test "matches with line and column" {
    var searcher: Searcher = .init("one\ntwo one\r\nthree\n", "one", false);
    const first = searcher.next().?;
    try testing.expectEqual(1, first.line_number);
    try testing.expectEqual(1, first.column);

    const second = searcher.next().?;
    try testing.expectEqual(2, second.line_number);
    try testing.expectEqual(5, second.column);
    try testing.expectEqualStrings("two one", second.line);

    try testing.expectEqual(null, searcher.next());
}

test "ignore case" {
    var strict: Searcher = .init("Hello", "hello", false);
    var relaxed: Searcher = .init("Hello", "hello", true);
    try testing.expectEqual(null, strict.next());
    try testing.expectEqual(1, relaxed.next().?.column);
}

test isBinary {
    try testing.expect(isBinary("\x7fELF\x00\x01"));
    try testing.expect(!isBinary("plain text"));
}
