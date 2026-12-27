const std = @import("std");
const Tokenizer = @import("tokenizer.zig").Tokenizer;
const Token = @import("tokenizer.zig").Token;

pub const Variables = std.StringArrayHashMapUnmanaged(f64);

pub const Error = error{
    BadNumber,
    UnknownCharacter,
    UnknownName,
    UnexpectedToken,
    DivisionByZero,
    TooDeep,
};

pub const Parser = struct {
    tokens: Tokenizer,
    token: Token = .end,
    variables: *const Variables,
    depth: u8 = 0,

    pub fn init(text: []const u8, variables: *const Variables) Parser {
        return .{ .tokens = .{ .text = text }, .variables = variables };
    }

    /// Calculates the whole text.
    pub fn evaluate(self: *Parser) Error!f64 {
        try self.advance();
        const result = try self.sum();
        if (self.token != .end) return error.UnexpectedToken;
        return result;
    }

    fn advance(self: *Parser) Error!void {
        self.token = try self.tokens.next();
    }

    /// Moves on if the current token is `symbol`.
    fn take(self: *Parser, symbol: u8) Error!bool {
        if (self.token != .symbol or self.token.symbol != symbol) return false;
        try self.advance();
        return true;
    }

    fn sum(self: *Parser) Error!f64 {
        var result = try self.product();
        while (true) {
            if (try self.take('+')) {
                result += try self.product();
            } else if (try self.take('-')) {
                result -= try self.product();
            } else return result;
        }
    }

    fn product(self: *Parser) Error!f64 {
        var result = try self.power();
        while (true) {
            if (try self.take('*')) {
                result *= try self.power();
            } else if (try self.take('/')) {
                const divisor = try self.power();
                if (divisor == 0) return error.DivisionByZero;
                result /= divisor;
            } else return result;
        }
    }

    fn power(self: *Parser) Error!f64 {
        if (self.depth == 100) return error.TooDeep;
        self.depth += 1;
        defer self.depth -= 1;

        if (try self.take('-')) return -try self.power();
        const base = try self.value();
        if (try self.take('^')) return std.math.pow(f64, base, try self.power());
        return base;
    }

    fn value(self: *Parser) Error!f64 {
        if (try self.take('(')) {
            const result = try self.sum();
            if (!try self.take(')')) return error.UnexpectedToken;
            return result;
        }
        const result = switch (self.token) {
            .number => |number| number,
            .name => |name| self.variables.get(name) orelse return error.UnknownName,
            else => return error.UnexpectedToken,
        };
        try self.advance();
        return result;
    }
};

fn calculate(text: []const u8) Error!f64 {
    const none: Variables = .empty;
    var parser: Parser = .init(text, &none);
    return parser.evaluate();
}

test "order of operations" {
    const cases = [_]struct { []const u8, f64 }{
        .{ "2 + 3 * 4", 14 },
        .{ "(2 + 3) * 4", 20 },
        .{ "10 - 4 - 3", 3 },
        .{ "2 ^ 3 ^ 2", 512 },
        .{ "-(1 + 2) * -2", 6 },
        .{ "-2 ^ 2", -4 },
        .{ "2 ^ -1", 0.5 },
        .{ "7 / 2", 3.5 },
    };
    for (cases) |case| {
        const text, const expected = case;
        try std.testing.expectEqual(expected, try calculate(text));
    }
}

test "mistakes" {
    try std.testing.expectError(error.UnexpectedToken, calculate("2 +"));
    try std.testing.expectError(error.UnexpectedToken, calculate("(2"));
    try std.testing.expectError(error.UnexpectedToken, calculate("2 3"));
    try std.testing.expectError(error.UnexpectedToken, calculate(""));
    try std.testing.expectError(error.DivisionByZero, calculate("1 / (2 - 2)"));
    try std.testing.expectError(error.TooDeep, calculate(&@as([200]u8, @splat('('))));
}
