const std = @import("std");

const Settings = struct { theme: []const u8, font_size: u8 };

pub fn main(init: std.process.Init) !void {
    const text =
        \\{
        \\  "theme": "dark",
        \\  "font_size": "big"
        \\}
    ;

    var scanner: std.json.Scanner = .initCompleteInput(init.gpa, text);
    defer scanner.deinit();
    var where: std.json.Diagnostics = .{};
    scanner.enableDiagnostics(&where);

    const parsed = std.json.parseFromTokenSource(Settings, init.gpa, &scanner, .{}) catch |err| {
        std.debug.print("settings.json:{d}:{d}: {t}\n", .{ where.getLine(), where.getColumn(), err });
        return;
    };
    defer parsed.deinit();
}
