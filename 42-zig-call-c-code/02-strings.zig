const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const slice: []const u8 = "report.txt"[0..6];

    // Zig to C: a copy with a zero at the end
    const for_c: [:0]u8 = try init.gpa.dupeSentinel(u8, slice, 0);
    defer init.gpa.free(for_c);
    const pointer: [*:0]const u8 = for_c.ptr;

    // C to Zig: count the bytes up to the zero
    const back: []const u8 = std.mem.span(pointer);
    std.debug.print("{s} {d}\n", .{ back, back.len });
}
