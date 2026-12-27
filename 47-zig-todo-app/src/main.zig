const std = @import("std");
const storage = @import("storage.zig");

const file_name = "todo.json";

const usage =
    \\usage: todo <command>
    \\
    \\  list                       show all tasks
    \\  add [--due DATE] <text>    add a task, DATE is like 2027-01-15
    \\  done <number>              mark a task as done
    \\  remove <number>            delete a task
    \\
;

const Command = enum { list, add, done, remove, help };

pub fn main(init: std.process.Init) !u8 {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    run(init, args[1..]) catch |err| {
        const message = switch (err) {
            error.Usage => usage,
            error.BadNumber => "Please give the number of a task.\n",
            error.NoSuchTask => "There's no task with this number.\n",
            error.EmptyText => "A task needs a text.\n",
            error.BadDate => "Write the date like 2027-01-15.\n",
            else => return err,
        };
        std.debug.print("{s}", .{message});
        return 1;
    };
    return 0;
}

fn run(init: std.process.Init, args: []const [:0]const u8) !void {
    const io = init.io;
    const arena = init.arena.allocator();
    const dir = std.Io.Dir.cwd();

    var buffer: [4096]u8 = undefined;
    var stdout = std.Io.File.stdout().writer(io, &buffer);
    const out = &stdout.interface;

    const name = if (args.len > 0) args[0] else "list";
    const rest = args[@min(1, args.len)..];
    const command = std.meta.stringToEnum(Command, name) orelse return error.Usage;

    var list = try storage.load(io, arena, dir, file_name);
    switch (command) {
        .help => return error.Usage,
        .list => {
            list.sort();
            for (list.tasks.items) |task| {
                const mark: u8 = if (task.done) 'x' else ' ';
                try out.print("{d:>3} [{c}] {s}", .{ task.id, mark, task.text });
                if (task.due) |due| try out.print(" (due {s})", .{due});
                try out.writeByte('\n');
            }
            if (list.tasks.items.len == 0) try out.writeAll("Nothing to do.\n");
        },
        .add => {
            const has_due = rest.len > 1 and std.mem.eql(u8, rest[0], "--due");
            const due: ?[]const u8 = if (has_due) rest[1] else null;
            const words = if (has_due) rest[2..] else rest;
            const text = try std.mem.join(arena, " ", words);

            const id = try list.add(arena, text, due);
            try storage.save(io, dir, file_name, list);
            try out.print("Added task {d}.\n", .{id});
        },
        .done => {
            const task = list.find(try taskNumber(rest)) orelse return error.NoSuchTask;
            task.done = true;
            try storage.save(io, dir, file_name, list);
            try out.print("Done: {s}\n", .{task.text});
        },
        .remove => {
            try list.remove(try taskNumber(rest));
            try storage.save(io, dir, file_name, list);
            try out.writeAll("Removed.\n");
        },
    }
    try out.flush();
}

fn taskNumber(args: []const [:0]const u8) !u32 {
    if (args.len != 1) return error.BadNumber;
    return std.fmt.parseInt(u32, args[0], 10) catch error.BadNumber;
}

test {
    _ = storage;
    _ = @import("list.zig");
}
