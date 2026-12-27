const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const text = "the cat and the dog and the bird";

    var counts: std.array_hash_map.String(u32) = .empty;
    defer counts.deinit(gpa);

    var words = std.mem.tokenizeScalar(u8, text, ' ');
    while (words.next()) |word| {
        const entry = try counts.getOrPut(gpa, word);
        if (!entry.found_existing) entry.value_ptr.* = 0;
        entry.value_ptr.* += 1;
    }

    var it = counts.iterator();
    while (it.next()) |entry| {
        print("{s} {d}\n", .{ entry.key_ptr.*, entry.value_ptr.* });
    }
}
