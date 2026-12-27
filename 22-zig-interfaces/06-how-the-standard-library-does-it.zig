const std = @import("std");
const Allocator = std.mem.Allocator;

const CountingAllocator = struct {
    parent: Allocator,
    calls: u32 = 0,

    fn allocator(self: *CountingAllocator) Allocator {
        return .{ .ptr = self, .vtable = &.{
            .alloc = alloc,
            .resize = Allocator.noResize,
            .remap = Allocator.noRemap,
            .free = free,
        } };
    }

    fn alloc(ctx: *anyopaque, len: usize, alignment: std.mem.Alignment, ra: usize) ?[*]u8 {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        self.calls += 1;
        return self.parent.rawAlloc(len, alignment, ra);
    }

    fn free(ctx: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ra: usize) void {
        const self: *CountingAllocator = @ptrCast(@alignCast(ctx));
        self.parent.rawFree(memory, alignment, ra);
    }
};

pub fn main(init: std.process.Init) !void {
    var counting: CountingAllocator = .{ .parent = init.gpa };
    const gpa = counting.allocator();

    var list: std.ArrayList(u32) = .empty;
    defer list.deinit(gpa);
    for (0..1000) |i| try list.append(gpa, @intCast(i));

    std.debug.print("1000 items, {d} allocations\n", .{counting.calls});
}
