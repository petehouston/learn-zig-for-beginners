const std = @import("std");
const Allocator = std.mem.Allocator;

pub fn Stack(comptime T: type) type {
    return struct {
        items: []T = &.{},
        len: usize = 0,

        const Self = @This();

        pub const empty: Self = .{};

        pub fn deinit(self: *Self, gpa: Allocator) void {
            gpa.free(self.items);
            self.* = undefined;
        }

        pub fn push(self: *Self, gpa: Allocator, value: T) !void {
            if (self.len == self.items.len) {
                self.items = try gpa.realloc(self.items, @max(4, self.len * 2));
            }
            self.items[self.len] = value;
            self.len += 1;
        }

        pub fn pop(self: *Self) ?T {
            if (self.len == 0) return null;
            self.len -= 1;
            return self.items[self.len];
        }

        pub fn peek(self: Self) ?T {
            return if (self.len == 0) null else self.items[self.len - 1];
        }
    };
}

test "last in, first out" {
    const gpa = std.testing.allocator;
    var stack: Stack(u8) = .empty;
    defer stack.deinit(gpa);

    for ("abcdef") |c| try stack.push(gpa, c);
    try std.testing.expectEqual('f', stack.pop());
    try std.testing.expectEqual('e', stack.peek());
    try std.testing.expectEqual(5, stack.len);
}
