const std = @import("std");
const print = std.debug.print;

const Notifier = struct {
    context: *anyopaque,
    sendFn: *const fn (context: *anyopaque, text: []const u8) void,

    fn send(self: Notifier, text: []const u8) void {
        self.sendFn(self.context, text);
    }
};

const Counter = struct {
    count: u32 = 0,

    fn notifier(self: *Counter) Notifier {
        return .{ .context = self, .sendFn = send };
    }

    fn send(context: *anyopaque, _: []const u8) void {
        const self: *Counter = @ptrCast(@alignCast(context));
        self.count += 1;
    }
};

const Prefix = struct {
    text: []const u8,

    fn notifier(self: *Prefix) Notifier {
        return .{ .context = self, .sendFn = send };
    }

    fn send(context: *anyopaque, text: []const u8) void {
        const self: *Prefix = @ptrCast(@alignCast(context));
        print("{s}{s}\n", .{ self.text, text });
    }
};

pub fn main() void {
    var counter: Counter = .{};
    var prefix: Prefix = .{ .text = ">> " };

    const all = [_]Notifier{ counter.notifier(), prefix.notifier() };
    for (all) |notifier| {
        notifier.send("disk almost full");
        notifier.send("disk full");
    }
    print("{d} counted\n", .{counter.count});
}
