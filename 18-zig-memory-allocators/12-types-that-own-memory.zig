const std = @import("std");
const Allocator = std.mem.Allocator;

const Grid = struct {
    width: usize,
    cells: []u8,

    fn init(gpa: Allocator, width: usize, height: usize) !Grid {
        const cells = try gpa.alloc(u8, width * height);
        @memset(cells, '.');
        return .{ .width = width, .cells = cells };
    }

    fn deinit(grid: *Grid, gpa: Allocator) void {
        gpa.free(grid.cells);
        grid.* = undefined;
    }

    fn at(grid: *Grid, x: usize, y: usize) *u8 {
        return &grid.cells[y * grid.width + x];
    }
};

pub fn main(init: std.process.Init) !void {
    var grid = try Grid.init(init.gpa, 6, 2);
    defer grid.deinit(init.gpa);

    grid.at(2, 1).* = '#';
    for (0..2) |y| std.debug.print("{s}\n", .{grid.cells[y * 6 ..][0..6]});
}
