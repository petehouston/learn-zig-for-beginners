const std = @import("std");
const print = std.debug.print;

fn parse(text: []const u8) !u32 {
    return std.fmt.parseInt(u32, text, 10);
}

pub fn main() void {
    const nickname: ?[]const u8 = null;
    print("{s}\n", .{nickname orelse "no nickname"});

    const count = parse("abc") catch 0;
    print("{d}\n", .{count});

    var age: u32 = 40;
    const pointer = &age;
    pointer.* += 1;
    print("{d}\n", .{age});

    const maybe: ?u32 = 7;
    print("{d}\n", .{maybe.?});
}
