const std = @import("std");

/// Counts the words in `text`. Words are separated by white space.
pub fn countWords(text: []const u8) usize {
    var count: usize = 0;
    var words = std.mem.tokenizeAny(u8, text, &std.ascii.whitespace);
    while (words.next()) |_| count += 1;
    return count;
}

test countWords {
    try std.testing.expectEqual(3, countWords(" one two\nthree "));
}
