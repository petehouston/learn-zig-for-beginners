const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const id: u32 = 42;
    print("[{d}] [{d:5}] [{d:0>5}] [{d:<5}]\n", .{ id, id, id, id });
    print("[{x}] [{x:0>4}] [{o}] [{b:0>8}]\n", .{ id, id, id, id });

    const ratio: f64 = 1234.5678;
    print("[{d}] [{d:.1}] [{d:.0}] [{e}]\n", .{ ratio, ratio, ratio, ratio });

    const file_size: u64 = 1_572_864;
    print("[{B:.2}] [{Bi:.2}]\n", .{ file_size, file_size });

    const change: i32 = 7;
    print("[{d}] [{d:>5}] [{d:>5}]\n", .{ change, change, -change });
}
