const std = @import("std");
const print = std.debug.print;

const Problem = struct { line: usize = 0, text: []const u8 = "" };

fn sumLines(input: []const u8, problem: *Problem) !u32 {
    var sum: u32 = 0;
    var number: usize = 1;
    var lines = std.mem.splitScalar(u8, input, '\n');
    while (lines.next()) |line| : (number += 1) {
        sum += std.fmt.parseInt(u32, line, 10) catch |err| {
            problem.* = .{ .line = number, .text = line };
            return err;
        };
    }
    return sum;
}

pub fn main() void {
    var problem: Problem = .{};
    const sum = sumLines("10\n20\n3O\n40", &problem) catch |err| {
        print("line {d}: '{s}' ({t})\n", .{ problem.line, problem.text, err });
        return;
    };
    print("{d}\n", .{sum});
}
