const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var board: [3][5]u8 = @splat(@splat('.'));
    board[0][1] = 'o';
    board[2][4] = 'x';

    for (board, 0..) |row, y| {
        print("{d} {s}\n", .{ y, row });
    }

    const width = board[0].len;
    print("{d} cells\n", .{board.len * width});
}
