const std = @import("std");

const Command = enum { add, list, clear };

pub fn main(init: std.process.Init) !u8 {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const name = if (args.len > 1) args[1] else "list";
    const command = std.meta.stringToEnum(Command, name) orelse {
        std.debug.print("unknown command {s}, try add, list or clear\n", .{name});
        return 2;
    };
    const rest = args[@min(2, args.len)..];

    switch (command) {
        .add => for (rest) |text| std.debug.print("added {q}\n", .{text}),
        .list => std.debug.print("nothing to show\n", .{}),
        .clear => std.debug.print("all gone\n", .{}),
    }
    return 0;
}
