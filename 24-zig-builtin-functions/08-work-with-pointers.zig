const std = @import("std");

const Task = struct { id: u32, link: u32 };

pub fn main() void {
    var task: Task = .{ .id = 41, .link = 0 };
    const link = &task.link;

    const same: *Task = @fieldParentPtr("link", link);
    same.id += 1;
    std.debug.print("{d}\n", .{task.id});
}
