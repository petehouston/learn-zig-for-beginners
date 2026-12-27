const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var fields = std.mem.splitScalar(u8, "Mia,,34,Oslo", ',');
    while (fields.next()) |field| print("[{s}]", .{field});
    print("\n", .{});

    var words = std.mem.tokenizeScalar(u8, "  two   words ", ' ');
    while (words.next()) |word| print("[{s}]", .{word});
    print("\n", .{});

    var parts = std.mem.tokenizeAny(u8, "a; b,c", " ;,");
    while (parts.next()) |part| print("[{s}]", .{part});
    print("\n", .{});

    var steps = std.mem.splitSequence(u8, "build -> test -> ship", " -> ");
    while (steps.next()) |step| print("[{s}]", .{step});
    print("\n", .{});
}
