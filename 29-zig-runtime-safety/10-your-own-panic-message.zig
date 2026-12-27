const std = @import("std");

pub const panic = std.debug.FullPanic(report);

fn report(message: []const u8, first_address: ?usize) noreturn {
    _ = first_address;
    std.debug.print("The program has a bug and must stop: {s}\n", .{message});
    std.process.exit(3);
}

pub fn main() void {
    var small: u8 = 255;
    _ = &small;
    small += 1;
}
