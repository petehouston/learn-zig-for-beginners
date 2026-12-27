const std = @import("std");
const print = std.debug.print;

fn SmallList(comptime T: type, comptime capacity: usize) type {
    return struct {
        buffer: [capacity]T = undefined,
        len: usize = 0,

        const Self = @This();

        fn append(self: *Self, value: T) error{Full}!void {
            if (self.len == capacity) return error.Full;
            self.buffer[self.len] = value;
            self.len += 1;
        }

        fn slice(self: *const Self) []const T {
            return self.buffer[0..self.len];
        }
    };
}

pub fn main() !void {
    var seats: SmallList(u8, 3) = .{};
    for ("ABCD") |seat| {
        seats.append(seat) catch print("no room for {c}\n", .{seat});
    }
    print("{s}\n", .{seats.slice()});
    print("{d} bytes\n", .{@sizeOf(SmallList(u8, 3))});
}
