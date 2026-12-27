const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const file = "Report-2026.PDF";

    print("{}\n", .{std.mem.eql(u8, file, "report-2026.pdf")});
    print("{}\n", .{std.ascii.eqlIgnoreCase(file, "report-2026.pdf")});
    print("{}\n", .{std.mem.startsWith(u8, file, "Report")});
    print("{}\n", .{std.ascii.endsWithIgnoreCase(file, ".pdf")});
    print("{t}\n", .{std.mem.order(u8, "apple", "banana")});
}
