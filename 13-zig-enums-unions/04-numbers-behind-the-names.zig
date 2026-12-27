const std = @import("std");
const print = std.debug.print;

const FileKind = enum(u8) {
    text = 1,
    image = 2,
    _,
};

pub fn main() void {
    const kinds = [_]u8{ 2, 77 };
    for (kinds) |number| {
        const kind: FileKind = @fromBackingInt(number);
        switch (kind) {
            .text => print("text\n", .{}),
            .image => print("image\n", .{}),
            _ => print("kind {d}, never seen\n", .{number}),
        }
    }
}
