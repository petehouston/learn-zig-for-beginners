const std = @import("std");
const Allocator = std.mem.Allocator;

/// The caller owns the returned text.
fn initials(gpa: Allocator, name: []const u8) ![]u8 {
    var result: std.ArrayList(u8) = .empty;
    errdefer result.deinit(gpa);

    var words = std.mem.tokenizeScalar(u8, name, ' ');
    while (words.next()) |word| {
        try result.append(gpa, std.ascii.toUpper(word[0]));
    }
    return result.toOwnedSlice(gpa);
}

pub fn main(init: std.process.Init) !void {
    const text = try initials(init.gpa, "mia rose berg");
    defer init.gpa.free(text);
    std.debug.print("{s}\n", .{text});
}
