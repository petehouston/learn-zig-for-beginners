const std = @import("std");

/// Counts the words in a C string. Returns -1 for a null pointer.
export fn count_words(text: ?[*:0]const u8) c_int {
    const slice = std.mem.span(text orelse return -1);
    var words = std.mem.tokenizeAny(u8, slice, " \t\r\n");
    var count: c_int = 0;
    while (words.next()) |_| count += 1;
    return count;
}
