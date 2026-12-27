const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    print("{d}\n", .{try std.fmt.parseInt(i32, "-250", 10)});
    print("{d}\n", .{try std.fmt.parseInt(u32, "1_000", 10)});
    print("{d}\n", .{try std.fmt.parseInt(u8, "ff", 16)});
    print("{d}\n", .{try std.fmt.parseInt(u8, "0b101", 0)});
    print("{d}\n", .{try std.fmt.parseFloat(f64, "3.25")});
    print("{d}\n", .{try std.fmt.parseFloat(f64, "1.5e3")});

    const bad = [_][]const u8{ "12kg", "", " 5", "300" };
    for (bad) |text| {
        if (std.fmt.parseInt(u8, text, 10)) |n| {
            print("{d}\n", .{n});
        } else |err| {
            print("'{s}': {t}\n", .{ text, err });
        }
    }
}
