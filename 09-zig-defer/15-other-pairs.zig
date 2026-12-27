const std = @import("std");
const print = std.debug.print;

const Section = struct {
    var depth: usize = 0;

    fn begin(name: []const u8) void {
        for (0..depth) |_| print("  ", .{});
        print("{s}\n", .{name});
        depth += 1;
    }

    fn end() void {
        depth -= 1;
    }
};

fn wheels() void {
    Section.begin("wheels");
    defer Section.end();
    Section.begin("tires");
    defer Section.end();
}

pub fn main() void {
    Section.begin("car");
    defer Section.end();
    wheels();
    Section.begin("engine");
    defer Section.end();
}
