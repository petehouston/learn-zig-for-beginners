const std = @import("std");
const calc = @import("calc.zig");

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    var variables: calc.Variables = .empty;
    try variables.put(arena, "pi", std.math.pi);

    var buffer: [1024]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &buffer);
    const in = &stdin.interface;

    while (true) {
        std.debug.print("> ", .{});
        const line = try in.takeDelimiter('\n') orelse break;
        const text = std.mem.trimEnd(u8, line, " \t\r");
        if (text.len == 0) continue;
        if (std.mem.eql(u8, text, "quit")) break;

        // "name = expression" stores the result
        const target, const expression = split(text);
        var parser: calc.Parser = .init(expression, &variables);
        const result = parser.evaluate() catch |err| {
            const offset = @intFromPtr(expression.ptr) - @intFromPtr(text.ptr);
            for (0..offset + parser.tokens.start + 2) |_| std.debug.print(" ", .{});
            std.debug.print("^ {s}\n", .{explain(err)});
            continue;
        };

        if (target) |name| {
            const entry = try variables.getOrPut(arena, name);
            if (!entry.found_existing) entry.key_ptr.* = try arena.dupe(u8, name);
            entry.value_ptr.* = result;
        }
        std.debug.print("  {d}\n", .{result});
    }
}

fn split(text: []const u8) struct { ?[]const u8, []const u8 } {
    const left, const right = std.mem.cutScalar(u8, text, '=') orelse return .{ null, text };
    const name = std.mem.trim(u8, left, " \t");
    if (name.len == 0 or !std.ascii.isAlphabetic(name[0])) return .{ null, text };
    for (name) |char| if (!std.ascii.isAlphanumeric(char)) return .{ null, text };
    return .{ name, right };
}

fn explain(err: calc.Error) []const u8 {
    return switch (err) {
        error.BadNumber => "this isn't a number",
        error.UnknownCharacter => "I don't know this character",
        error.UnknownName => "there's no value with this name",
        error.UnexpectedToken => "I didn't expect this here",
        error.DivisionByZero => "that's a division by zero",
        error.TooDeep => "too many parentheses",
    };
}
