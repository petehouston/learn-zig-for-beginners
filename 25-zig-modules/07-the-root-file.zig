const std = @import("std");

pub const std_options: std.Options = .{
    .log_level = .warn,
};

pub fn main() void {
    std.log.info("not shown", .{});
    std.log.warn("low battery", .{});
}
