const std = @import("std");

pub const Options = struct {
    word: []const u8 = "",
    folder: []const u8 = ".",
    ignore_case: bool = false,
    count_only: bool = false,

    pub fn parse(args: []const [:0]const u8) !Options {
        var options: Options = .{};
        var position: usize = 0;
        for (args) |arg| {
            if (std.mem.eql(u8, arg, "-i")) {
                options.ignore_case = true;
            } else if (std.mem.eql(u8, arg, "-c")) {
                options.count_only = true;
            } else {
                switch (position) {
                    0 => options.word = arg,
                    1 => options.folder = arg,
                    else => return error.TooManyArguments,
                }
                position += 1;
            }
        }
        if (options.word.len == 0) return error.MissingWord;
        return options;
    }
};

test "options" {
    const options: Options = try .parse(&.{ "-i", "todo", "src" });
    try std.testing.expectEqualStrings("todo", options.word);
    try std.testing.expectEqualStrings("src", options.folder);
    try std.testing.expect(options.ignore_case and !options.count_only);

    try std.testing.expectError(error.MissingWord, Options.parse(&.{"-c"}));
}
