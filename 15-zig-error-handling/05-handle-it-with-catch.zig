const std = @import("std");
const print = std.debug.print;

fn parse(text: []const u8) !u32 {
    return std.fmt.parseInt(u32, text, 10);
}

fn total(items: []const []const u8) u32 {
    var sum: u32 = 0;
    for (items) |item| {
        sum += parse(item) catch continue;
    }
    return sum;
}

pub fn main() void {
    const copies = parse("three") catch 1;
    print("{d} copy\n", .{copies});

    print("sum {d}\n", .{total(&.{ "5", "x", "7" })});

    const size = parse("99999999999") catch |err| size: {
        print("using the default size, {t}\n", .{err});
        break :size 64;
    };
    print("size {d}\n", .{size});
}
