const std = @import("std");

const Handle = opaque {
    fn from(number: *u32) *Handle {
        return @ptrCast(number);
    }

    fn value(handle: *Handle) u32 {
        const number: *u32 = @ptrCast(@alignCast(handle));
        return number.*;
    }
};

pub fn main() void {
    var secret: u32 = 42;
    const handle = Handle.from(&secret);
    std.debug.print("{d}\n", .{handle.value()});
}
