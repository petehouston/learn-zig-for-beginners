const std = @import("std");
const print = std.debug.print;

fn sumPart(numbers: []const u32, result: *u64) void {
    var sum: u64 = 0;
    for (numbers) |n| sum += n;
    result.* = sum;
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const numbers = try gpa.alloc(u32, 1_000_000);
    defer gpa.free(numbers);
    for (numbers, 0..) |*n, i| n.* = @intCast(i % 10);

    const thread_count = 4;
    const part = numbers.len / thread_count;
    var results: [thread_count]u64 = @splat(0);
    var threads: [thread_count]std.Thread = undefined;

    for (&threads, &results, 0..) |*thread, *result, i| {
        const end = if (i == thread_count - 1) numbers.len else (i + 1) * part;
        thread.* = try std.Thread.spawn(.{}, sumPart, .{ numbers[i * part .. end], result });
    }
    for (threads) |thread| thread.join();

    var total: u64 = 0;
    for (results) |result| total += result;
    print("{d}\n", .{total});
}
