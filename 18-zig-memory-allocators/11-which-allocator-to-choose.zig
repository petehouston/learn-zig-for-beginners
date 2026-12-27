const std = @import("std");

pub fn main() !void {
    var safe: std.heap.SafeAllocator = .init(std.heap.page_allocator, .{});
    defer std.debug.assert(safe.deinit() == 0);
    const gpa = safe.allocator();

    const data = try gpa.alloc(u8, 10);
    defer gpa.free(data);
    std.debug.print("{d}\n", .{data.len});
}
