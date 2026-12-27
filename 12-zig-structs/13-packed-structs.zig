const std = @import("std");
const print = std.debug.print;

const Rights = packed struct(u8) {
    read: bool = false,
    write: bool = false,
    delete: bool = false,
    level: u3 = 0,
    _: u2 = 0,
};

pub fn main() void {
    var rights: Rights = .{ .read = true, .level = 5 };
    rights.write = true;

    const bits: u8 = @bitCast(rights);
    print("{b:0>8} in {d} byte\n", .{ bits, @sizeOf(Rights) });

    const loaded: Rights = @bitCast(@as(u8, 0b0000_0101));
    print("read {}, write {}, delete {}\n", .{ loaded.read, loaded.write, loaded.delete });
    print("same: {}\n", .{rights == loaded});
}
