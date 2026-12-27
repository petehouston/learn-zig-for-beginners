const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const dir = std.Io.Dir.cwd();
    try dir.writeFile(io, .{ .sub_path = "temps.txt", .data = "21.5\n19\n\n23.25\n" });

    const file = try dir.openFile(io, "temps.txt", .{});
    defer file.close(io);

    var buffer: [4096]u8 = undefined;
    var file_reader = file.reader(io, &buffer);
    const in = &file_reader.interface;

    var sum: f64 = 0;
    var count: usize = 0;
    while (try in.takeDelimiter('\n')) |line| {
        const text = std.mem.trim(u8, line, " \r");
        if (text.len == 0) continue;
        sum += try std.fmt.parseFloat(f64, text);
        count += 1;
    }
    std.debug.print("{d} values, average {d:.2}\n", .{ count, sum / @as(f64, @floatFromInt(count)) });
}
