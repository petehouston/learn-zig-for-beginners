const std = @import("std");

fn readNumber(in: *std.Io.Reader) !i64 {
    while (try in.takeDelimiter('\n')) |line| {
        const text = std.mem.trim(u8, line, " \t\r");
        return std.fmt.parseInt(i64, text, 10) catch continue;
    }
    return error.EndOfInput;
}

test "wrong lines are skipped" {
    var in: std.Io.Reader = .fixed("abc\n\n 17 \n");
    try std.testing.expectEqual(17, try readNumber(&in));
}

test "the input may end early" {
    var in: std.Io.Reader = .fixed("abc\n");
    try std.testing.expectError(error.EndOfInput, readNumber(&in));
}
