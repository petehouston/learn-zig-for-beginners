const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    var arena_state: std.heap.ArenaAllocator = .init(init.gpa);
    defer arena_state.deinit();
    const arena = arena_state.allocator();

    for ([_][]const u8{ "/", "/about", "/contact" }) |path| {
        defer _ = arena_state.reset(.retain_capacity);
        const page = try arena.print("<h1>{s}</h1>", .{path});
        print("{s}\n", .{page});
    }
}
