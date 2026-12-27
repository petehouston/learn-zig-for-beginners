const std = @import("std");

fn offsetAt(zone: std.Tz, seconds: i64) i64 {
    var offset: i64 = if (zone.timetypes.len > 0) zone.timetypes[0].offset else 0;
    for (zone.transitions) |change| {
        if (change.ts > seconds) break;
        offset = change.timetype.offset;
    }
    return offset;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const file = try std.Io.Dir.openFileAbsolute(io, "/usr/share/zoneinfo/Europe/Vienna", .{});
    defer file.close(io);

    var buffer: [4096]u8 = undefined;
    var file_reader = file.reader(io, &buffer);
    var zone = try std.Tz.parse(init.gpa, &file_reader.interface);
    defer zone.deinit();

    for ([_]i64{ 1_798_344_000, 1_783_000_000 }) |seconds| {
        std.debug.print("{d}: UTC plus {d} minutes\n", .{ seconds, @divTrunc(offsetAt(zone, seconds), 60) });
    }
}
