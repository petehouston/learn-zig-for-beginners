const std = @import("std");

pub fn main() !void {
    var safe: std.heap.SafeAllocator = .init(std.heap.page_allocator, .{});
    defer _ = safe.deinit();

    var threaded: std.Io.Threaded = .init(safe.allocator(), .{});
    defer threaded.deinit();
    const io = threaded.io();

    try io.sleep(.fromMilliseconds(5), .awake);
    std.debug.print("my own io\n", .{});
}
