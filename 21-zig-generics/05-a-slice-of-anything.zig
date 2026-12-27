const std = @import("std");
const print = std.debug.print;

fn count(comptime T: type, items: []const T, matches: *const fn (T) bool) usize {
    var total: usize = 0;
    for (items) |item| {
        if (matches(item)) total += 1;
    }
    return total;
}

fn map(comptime In: type, comptime Out: type, in: []const In, out: []Out, change: *const fn (In) Out) []Out {
    for (in, out[0..in.len]) |item, *slot| slot.* = change(item);
    return out[0..in.len];
}

fn contains(comptime T: type, items: []const T, wanted: T) bool {
    return std.mem.findScalar(T, items, wanted) != null;
}

fn isLong(word: []const u8) bool {
    return word.len > 4;
}

fn length(word: []const u8) usize {
    return word.len;
}

pub fn main() void {
    const words = [_][]const u8{ "tea", "coffee", "water", "milk" };
    print("{d} long words\n", .{count([]const u8, &words, isLong)});

    var buffer: [8]usize = undefined;
    print("{any}\n", .{map([]const u8, usize, &words, &buffer, length)});
    print("{}\n", .{contains(usize, &.{ 3, 6, 5 }, 6)});
}
