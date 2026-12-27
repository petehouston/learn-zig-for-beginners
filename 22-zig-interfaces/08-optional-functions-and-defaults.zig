const std = @import("std");
const print = std.debug.print;

const Plugin = struct {
    name: []const u8,
    start: *const fn () void,
    stop: ?*const fn () void = null,

    fn run(plugin: Plugin) void {
        plugin.start();
        if (plugin.stop) |stop| stop() else print("{s}: nothing to stop\n", .{plugin.name});
    }
};

fn openLog() void {
    print("log opened\n", .{});
}

fn closeLog() void {
    print("log closed\n", .{});
}

fn sayHello() void {
    print("hello\n", .{});
}

pub fn main() void {
    const plugins = [_]Plugin{
        .{ .name = "log", .start = openLog, .stop = closeLog },
        .{ .name = "greeter", .start = sayHello },
    };
    for (plugins) |plugin| plugin.run();
}
