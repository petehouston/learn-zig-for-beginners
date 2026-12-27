const std = @import("std");
const Io = std.Io;
const search = @import("search.zig");

const Shared = struct {
    io: Io,
    gpa: std.mem.Allocator,
    dir: Io.Dir,
    word: []const u8,
    limit: Io.Semaphore = .{ .permits = 64 },
    matches: std.atomic.Value(usize) = .init(0),
};

fn countInFile(shared: *Shared, path: []const u8) void {
    defer shared.gpa.free(path);
    shared.limit.waitUncancelable(shared.io);
    defer shared.limit.post(shared.io);

    const content = shared.dir.readFileAlloc(
        shared.io,
        path,
        shared.gpa,
        .limited(16 * 1024 * 1024),
    ) catch return;
    defer shared.gpa.free(content);
    if (search.isBinary(content)) return;

    var searcher: search.Searcher = .init(content, shared.word, false);
    while (searcher.next()) |_| _ = shared.matches.fetchAdd(1, .monotonic);
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());
    if (args.len != 3) std.process.fatal("usage: parallel <word> <folder>", .{});

    var dir = try Io.Dir.cwd().openDir(io, args[2], .{ .iterate = true });
    defer dir.close(io);
    var shared: Shared = .{ .io = io, .gpa = init.gpa, .dir = dir, .word = args[1] };

    var walker = try dir.walk(init.gpa);
    defer walker.deinit();

    var group: Io.Group = .init;
    defer group.cancel(io);
    while (try walker.next(io)) |entry| {
        if (entry.kind != .file) continue;
        const path = try init.gpa.dupe(u8, entry.path);
        group.async(io, countInFile, .{ &shared, path });
    }
    try group.await(io);

    std.debug.print("{d} matches\n", .{shared.matches.load(.monotonic)});
}
