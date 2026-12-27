const std = @import("std");

const Compare = *const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int;
extern "c" fn qsort(base: *anyopaque, count: usize, size: usize, compare: Compare) void;

fn byValue(a: ?*const anyopaque, b: ?*const anyopaque) callconv(.c) c_int {
    const left: *const i32 = @ptrCast(@alignCast(a.?));
    const right: *const i32 = @ptrCast(@alignCast(b.?));
    return switch (std.math.order(left.*, right.*)) {
        .lt => -1,
        .eq => 0,
        .gt => 1,
    };
}

pub fn main() void {
    var numbers = [_]i32{ 9, -3, 4 };
    qsort(&numbers, numbers.len, @sizeOf(i32), byValue);
    std.debug.print("{any}\n", .{numbers});
}
