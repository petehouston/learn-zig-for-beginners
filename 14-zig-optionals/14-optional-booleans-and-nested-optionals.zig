const std = @import("std");
const print = std.debug.print;

fn report(newsletter: ?bool) void {
    if (newsletter) |yes| {
        print("{s}\n", .{if (yes) "subscribed" else "declined"});
    } else {
        print("not asked yet\n", .{});
    }
}

pub fn main() void {
    report(true);
    report(false);
    report(null);
    print("{}\n", .{(@as(?bool, false)) orelse true});
}
