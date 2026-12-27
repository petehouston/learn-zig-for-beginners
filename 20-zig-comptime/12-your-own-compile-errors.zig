const std = @import("std");
const assert = std.debug.assert;

const Header = extern struct { magic: u32, version: u16, flags: u16 };

comptime {
    assert(@sizeOf(Header) == 8);
    assert(@offsetOf(Header, "flags") == 6);
}

pub fn main() void {
    std.debug.print("the header has {d} bytes\n", .{@sizeOf(Header)});
}
