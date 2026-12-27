const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    print("{d} {d} {d}\n", .{ @alignOf(u8), @alignOf(u32), @alignOf(u64) });

    var buffer: [64]u8 align(16) = undefined;
    print("{s}\n", .{@typeName(@TypeOf(&buffer))});
    print("{}\n", .{@intFromPtr(&buffer) % 16 == 0});

    const words = std.mem.bytesAsSlice(u32, buffer[0..16]);
    words[0] = 0x01020304;
    print("{d} words, first byte {d}\n", .{ words.len, buffer[0] });
}
