const std = @import("std");
const Io = std.Io;
const print = std.debug.print;

const Kitchen = struct {
    dish: []const u8 = "",
    ready: Io.Event = .unset,

    fn cook(kitchen: *Kitchen, io: Io) void {
        kitchen.dish = "soup";
        print("cooked\n", .{});
        kitchen.ready.set(io);
    }
};

pub fn main(init: std.process.Init) !void {
    var kitchen: Kitchen = .{};
    const cook = try std.Thread.spawn(.{}, Kitchen.cook, .{ &kitchen, init.io });
    defer cook.join();

    try kitchen.ready.wait(init.io);
    print("eat {s}\n", .{kitchen.dish});
}
