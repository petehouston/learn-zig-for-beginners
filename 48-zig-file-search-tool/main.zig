const std = @import("std");
const Io = std.Io;
const Options = @import("options.zig").Options;
const search = @import("search.zig");

const max_file_size = 16 * 1024 * 1024;

pub fn main(init: std.process.Init) !u8 {
    const io = init.io;
    const gpa = init.gpa;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const options = Options.parse(args[1..]) catch {
        std.debug.print("usage: find-text [-i] [-c] <word> [folder]\n", .{});
        return 2;
    };

    var dir = Io.Dir.cwd().openDir(io, options.folder, .{ .iterate = true }) catch |err| {
        std.debug.print("{s}: {t}\n", .{ options.folder, err });
        return 2;
    };
    defer dir.close(io);

    var buffer: [8 * 1024]u8 = undefined;
    var stdout = Io.File.stdout().writer(io, &buffer);
    const out = &stdout.interface;

    var total: usize = 0;
    var walker = try dir.walkSelectively(gpa);
    defer walker.deinit();

    while (try walker.next(io)) |entry| {
        switch (entry.kind) {
            .directory => if (entry.basename[0] != '.') walker.enter(io, entry) catch |err| {
                std.debug.print("{s}: {t}\n", .{ entry.path, err });
            },
            .file => total += searchFile(io, gpa, dir, entry.path, options, out) catch |err| switch (err) {
                error.WriteFailed, error.OutOfMemory => return err,
                else => blk: {
                    std.debug.print("{s}: {t}\n", .{ entry.path, err });
                    break :blk 0;
                },
            },
            else => {},
        }
    }
    try out.flush();
    return if (total > 0) 0 else 1;
}

/// Prints all matches of one file and returns their number.
fn searchFile(
    io: Io,
    gpa: std.mem.Allocator,
    dir: Io.Dir,
    path: []const u8,
    options: Options,
    out: *Io.Writer,
) !usize {
    const content = try dir.readFileAlloc(io, path, gpa, .limited(max_file_size));
    defer gpa.free(content);
    if (search.isBinary(content)) return 0;

    var count: usize = 0;
    var searcher: search.Searcher = .init(content, options.word, options.ignore_case);
    while (searcher.next()) |match| {
        count += 1;
        if (options.count_only) continue;
        try out.print("{s}:{d}:{d}: {s}\n", .{ path, match.line_number, match.column, match.line });
    }
    if (options.count_only and count > 0) try out.print("{s}: {d}\n", .{ path, count });
    return count;
}
