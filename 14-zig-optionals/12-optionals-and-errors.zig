const std = @import("std");
const print = std.debug.print;

const Settings = struct { volume: ?[]const u8 };

fn readVolume(settings: Settings) !?u8 {
    const text = settings.volume orelse return null;
    return try std.fmt.parseInt(u8, text, 10);
}

pub fn main() !void {
    print("{?d}\n", .{try readVolume(.{ .volume = "80" })});
    print("{?d}\n", .{try readVolume(.{ .volume = null })});

    if (readVolume(.{ .volume = "loud" })) |volume| {
        print("{?d}\n", .{volume});
    } else |err| {
        print("bad volume: {t}\n", .{err});
    }
}
