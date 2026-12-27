const std = @import("std");

fn askNumber(
    in: *std.Io.Reader,
    question: []const u8,
    min: i64,
    max: i64,
) !i64 {
    while (true) {
        std.debug.print("{s} ({d} to {d}): ", .{ question, min, max });

        const line = try in.takeDelimiter('\n') orelse return error.EndOfInput;
        const text = std.mem.trim(u8, line, " \t\r");

        const number = std.fmt.parseInt(i64, text, 10) catch {
            std.debug.print("Please type a whole number.\n", .{});
            continue;
        };
        if (number < min or number > max) {
            std.debug.print("That's out of range.\n", .{});
            continue;
        }
        return number;
    }
}

pub fn main(init: std.process.Init) !void {
    var in_buffer: [256]u8 = undefined;
    var stdin = std.Io.File.stdin().reader(init.io, &in_buffer);

    const count = try askNumber(&stdin.interface, "How many tickets?", 1, 20);
    std.debug.print("{d} tickets cost {d} euros.\n", .{ count, count * 15 });
}
