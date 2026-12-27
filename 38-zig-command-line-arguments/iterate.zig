const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var args = init.minimal.args.iterate();
    _ = args.skip();

    var sum: i64 = 0;
    while (args.next()) |arg| sum += try std.fmt.parseInt(i64, arg, 10);
    std.debug.print("{d}\n", .{sum});
}
