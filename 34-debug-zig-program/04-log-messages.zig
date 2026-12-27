const std = @import("std");
const log = std.log.scoped(.backup);

pub const std_options: std.Options = .{
    .log_level = .info,
};

pub fn main() void {
    std.log.info("program started", .{});
    log.debug("checking {d} files", .{120});
    log.info("copied {d} files", .{118});
    log.warn("{d} files were locked", .{2});
    log.err("no space left on {s}", .{"/dev/sdb1"});
}
