const std = @import("std");

pub fn main() void {
    const points: u32 = 83;
    const grade: u8 = if (points >= 90) 'A' else if (points >= 80) 'B' else 'C';
    std.debug.print("grade {c}\n", .{grade});
}
