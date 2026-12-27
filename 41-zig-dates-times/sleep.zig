const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const pause: std.Io.Duration = .fromMilliseconds(1500);
    std.debug.print("{f}, {d} s, {d} ms\n", .{ pause, pause.toSeconds(), pause.toMilliseconds() });

    var n: u8 = 3;
    while (n > 0) : (n -= 1) {
        std.debug.print("{d}\n", .{n});
        try io.sleep(.fromMilliseconds(20), .awake);
    }
    std.debug.print("done\n", .{});
}
