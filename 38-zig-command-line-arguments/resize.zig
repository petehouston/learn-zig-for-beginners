const std = @import("std");

const usage =
    \\usage: resize [options] <file>...
    \\
    \\  --width N      new width in pixels (default 640)
    \\  -v, --verbose  say what happens
    \\  -h, --help     show this text
    \\
;

const Options = struct {
    width: u32 = 640,
    verbose: bool = false,
    files: []const []const u8 = &.{},
};

fn isOneOf(arg: []const u8, short: []const u8, long: []const u8) bool {
    return std.mem.eql(u8, arg, short) or std.mem.eql(u8, arg, long);
}

fn parse(arena: std.mem.Allocator, args: []const [:0]const u8) !Options {
    var options: Options = .{};
    var files: std.ArrayList([]const u8) = .empty;

    var i: usize = 0;
    while (i < args.len) : (i += 1) {
        const arg = args[i];
        if (isOneOf(arg, "-h", "--help")) {
            return error.HelpWanted;
        } else if (isOneOf(arg, "-v", "--verbose")) {
            options.verbose = true;
        } else if (std.mem.eql(u8, arg, "--width")) {
            i += 1;
            if (i == args.len) return error.MissingValue;
            options.width = std.fmt.parseInt(u32, args[i], 10) catch return error.BadNumber;
        } else if (std.mem.startsWith(u8, arg, "-")) {
            return error.UnknownOption;
        } else {
            try files.append(arena, arg);
        }
    }
    if (files.items.len == 0) return error.MissingFile;
    options.files = files.items;
    return options;
}

pub fn main(init: std.process.Init) !u8 {
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);

    const options = parse(arena, args[1..]) catch |err| switch (err) {
        error.HelpWanted => {
            std.debug.print("{s}", .{usage});
            return 0;
        },
        error.OutOfMemory => return err,
        else => {
            std.debug.print("error: {t}\n\n{s}", .{ err, usage });
            return 2;
        },
    };

    for (options.files) |file| {
        if (options.verbose) std.debug.print("{s} becomes {d} pixels wide\n", .{ file, options.width });
    }
    return 0;
}

test "width needs a value" {
    var arena: std.heap.ArenaAllocator = .init(std.testing.allocator);
    defer arena.deinit();
    try std.testing.expectError(error.MissingValue, parse(arena.allocator(), &.{"--width"}));
}
