const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const env = init.environ_map;

    const lang = env.get("APP_LANG") orelse "en";
    const port = if (env.get("APP_PORT")) |text|
        std.fmt.parseInt(u16, text, 10) catch std.process.fatal("APP_PORT isn't a port: {s}", .{text})
    else
        8080;
    const debug = env.contains("APP_DEBUG");

    std.debug.print("{s} {d} {}\n", .{ lang, port, debug });
}
