const std = @import("std");

const Money = struct {
    cents: u32,

    pub fn jsonStringify(self: Money, out: anytype) !void {
        try out.print("\"{d}.{d:0>2}\"", .{ self.cents / 100, self.cents % 100 });
    }

    pub fn jsonParse(gpa: std.mem.Allocator, source: anytype, options: std.json.ParseOptions) !Money {
        const text = try std.json.innerParse([]const u8, gpa, source, options);
        const whole, const rest = std.mem.cutScalar(u8, text, '.') orelse return error.UnexpectedToken;
        if (rest.len != 2) return error.UnexpectedToken;
        return .{ .cents = try std.fmt.parseInt(u32, whole, 10) * 100 + try std.fmt.parseInt(u32, rest, 10) };
    }
};

pub fn main(init: std.process.Init) !void {
    const parsed = try std.json.parseFromSlice([]const Money, init.gpa, "[\"12.50\", \"0.99\"]", .{});
    defer parsed.deinit();

    std.debug.print("{d} cents\n", .{parsed.value[0].cents});
    std.debug.print("{f}\n", .{std.json.fmt(parsed.value, .{})});
}
