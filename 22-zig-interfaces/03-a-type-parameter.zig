const std = @import("std");
const print = std.debug.print;

const Screen = struct {
    fn send(_: *Screen, text: []const u8) void {
        print("screen: {s}\n", .{text});
    }
};

const Recorder = struct {
    count: u32 = 0,

    fn send(self: *Recorder, _: []const u8) void {
        self.count += 1;
    }
};

fn runBackup(notifier: anytype) void {
    notifier.send("backup started");
    notifier.send("backup done");
}

pub fn main() void {
    var screen: Screen = .{};
    runBackup(&screen);

    var recorder: Recorder = .{};
    runBackup(&recorder);
    print("{d} messages recorded\n", .{recorder.count});
}
