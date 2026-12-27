const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    var buffer: [64]u8 = undefined;
    var fixed: std.heap.FixedBufferAllocator = .init(&buffer);
    const gpa = fixed.allocator();

    const a = try gpa.alloc(u8, 40);
    print("got {d}\n", .{a.len});

    if (gpa.alloc(u8, 40)) |b| {
        print("got {d}\n", .{b.len});
    } else |err| {
        print("{t}\n", .{err});
    }

    fixed.reset();
    const c = try gpa.alloc(u8, 60);
    print("got {d}\n", .{c.len});
}
