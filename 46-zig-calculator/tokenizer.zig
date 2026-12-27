const std = @import("std");

pub const Token = union(enum) {
    number: f64,
    name: []const u8,
    symbol: u8,
    end,
};

pub const Tokenizer = struct {
    text: []const u8,
    pos: usize = 0,
    /// Where the last token began, for error messages.
    start: usize = 0,

    pub fn next(self: *Tokenizer) !Token {
        while (self.pos < self.text.len and std.ascii.isWhitespace(self.text[self.pos])) self.pos += 1;
        self.start = self.pos;
        if (self.pos == self.text.len) return .end;

        const char = self.text[self.pos];
        if (std.ascii.isDigit(char) or char == '.') {
            const digits = self.takeWhile(isNumberPart);
            const value = std.fmt.parseFloat(f64, digits) catch return error.BadNumber;
            return .{ .number = value };
        }
        if (std.ascii.isAlphabetic(char)) {
            return .{ .name = self.takeWhile(std.ascii.isAlphanumeric) };
        }
        self.pos += 1;
        return switch (char) {
            '+', '-', '*', '/', '^', '(', ')', '=' => .{ .symbol = char },
            else => error.UnknownCharacter,
        };
    }

    fn takeWhile(self: *Tokenizer, comptime accept: fn (u8) bool) []const u8 {
        const from = self.pos;
        while (self.pos < self.text.len and accept(self.text[self.pos])) self.pos += 1;
        return self.text[from..self.pos];
    }

    fn isNumberPart(char: u8) bool {
        return std.ascii.isDigit(char) or char == '.';
    }
};

test "numbers, names and symbols" {
    var tokens: Tokenizer = .{ .text = " 12*x1 " };
    try std.testing.expectEqual(12, (try tokens.next()).number);
    try std.testing.expectEqual('*', (try tokens.next()).symbol);
    try std.testing.expectEqualStrings("x1", (try tokens.next()).name);
    try std.testing.expectEqual(.end, try tokens.next());
    try std.testing.expectEqual(.end, try tokens.next());
}

test "errors" {
    var tokens: Tokenizer = .{ .text = "1.2.3 $" };
    try std.testing.expectError(error.BadNumber, tokens.next());
    try std.testing.expectError(error.UnknownCharacter, tokens.next());
    try std.testing.expectEqual(6, tokens.start);
}
