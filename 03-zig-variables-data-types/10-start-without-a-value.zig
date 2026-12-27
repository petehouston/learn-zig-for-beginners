const std = @import("std");

pub fn main() void {
    var grade: u8 = undefined;

    const points: u32 = 83;
    if (points >= 90) {
        grade = 'A';
    } else if (points >= 80) {
        grade = 'B';
    } else {
        grade = 'C';
    }

    std.debug.print("grade {c}\n", .{grade});
}
