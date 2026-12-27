const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    var active: u32 = 0;
    {
        active += 1;
        defer {
            active -= 1;
            print("active now: {d}\n", .{active});
        }
        print("active now: {d}\n", .{active});
    }
}
