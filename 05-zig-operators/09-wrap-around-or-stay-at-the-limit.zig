const std = @import("std");
const print = std.debug.print;

fn hash(text: []const u8) u32 {
    var h: u32 = 5381;
    for (text) |byte| {
        h = h *% 33 +% byte;
    }
    return h;
}

pub fn main() void {
    var volume: u8 = 240;
    volume +|= 30;
    print("volume {d}\n", .{volume});

    var stock: u32 = 3;
    stock -|= 5;
    print("stock {d}\n", .{stock});

    const clock: u8 = 255;
    print("clock {d}\n", .{clock +% 1});
    print("hash {d}\n", .{hash("hello zig")});
}
