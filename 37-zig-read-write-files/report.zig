const std = @import("std");

const Item = struct { name: []const u8, cents: u32 };

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();
    const items = [_]Item{
        .{ .name = "tea", .cents = 450 },
        .{ .name = "honey", .cents = 799 },
    };

    {
        const file = try dir.createFile(io, "report.txt", .{});
        defer file.close(io);

        var buffer: [4096]u8 = undefined;
        var file_writer = file.writer(io, &buffer);
        const out = &file_writer.interface;

        for (items) |item| {
            try out.print("{s:<8}{d:>3}.{d:0>2}\n", .{ item.name, item.cents / 100, item.cents % 100 });
        }
        try out.flush();
    }

    var content: [256]u8 = undefined;
    std.debug.print("{s}", .{try dir.readFile(io, "report.txt", &content)});
}
