const std = @import("std");
const print = std.debug.print;

fn squares(gpa: std.mem.Allocator, count: usize) ![]u64 {
    var list: std.ArrayList(u64) = try .initCapacity(gpa, count);
    errdefer list.deinit(gpa);
    for (0..count) |i| list.appendAssumeCapacity(i * i);
    return list.toOwnedSlice(gpa);
}

pub fn main(init: std.process.Init) !void {
    const result = try squares(init.gpa, 8);
    defer init.gpa.free(result);
    print("{any}\n", .{result});

    var buffer: [4]u32 = undefined;
    var small: std.ArrayList(u32) = .initBuffer(&buffer);
    for (1..6) |i| {
        small.appendBounded(@intCast(i)) catch {
            print("{d} did not fit\n", .{i});
        };
    }
    print("{any}\n", .{small.items});
}
