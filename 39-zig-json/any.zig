const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const text =
        \\{"city": "Lisbon", "days": [{"temp": 18.5}, {"temp": 21}], "note": null}
    ;
    const parsed = try std.json.parseFromSlice(std.json.Value, init.gpa, text, .{});
    defer parsed.deinit();

    const root = parsed.value.object;
    std.debug.print("{s}\n", .{root.get("city").?.string});

    for (root.get("days").?.array.items) |day| {
        switch (day.object.get("temp").?) {
            .integer => |n| std.debug.print("{d} (integer)\n", .{n}),
            .float => |n| std.debug.print("{d} (float)\n", .{n}),
            else => std.debug.print("no number\n", .{}),
        }
    }

    var fields = root.iterator();
    while (fields.next()) |field| {
        std.debug.print("{s}: {t}\n", .{ field.key_ptr.*, field.value_ptr.* });
    }
}
