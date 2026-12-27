const std = @import("std");
const print = std.debug.print;

const squares = blk: {
    var table: [10]u32 = undefined;
    for (&table, 0..) |*entry, i| entry.* = i * i;
    break :blk table;
};

const vowel_table = blk: {
    var table: [256]bool = @splat(false);
    for ("aeiouAEIOU") |c| table[c] = true;
    break :blk table;
};

pub fn main() void {
    print("{any}\n", .{squares});

    var vowels: u32 = 0;
    for ("Compile time is a good time") |c| {
        if (vowel_table[c]) vowels += 1;
    }
    print("{d} vowels\n", .{vowels});
}
