const std = @import("std");

fn getStatus(client: *std.http.Client, url: []const u8) !std.http.Status {
    const result = try client.fetch(.{ .location = .{ .url = url } });
    return result.status;
}

const Race = union(enum) {
    done: @typeInfo(@TypeOf(getStatus)).@"fn".return_type.?,
    too_late: std.Io.Cancelable!void,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    var client: std.http.Client = .{ .allocator = init.gpa, .io = io };
    defer client.deinit();

    var buffer: [2]Race = undefined;
    var race: std.Io.Select(Race) = .init(io, &buffer);
    defer race.cancelDiscard();

    try race.concurrent(.done, getStatus, .{ &client, "http://127.0.0.1:8080/slow" });
    try race.concurrent(.too_late, std.Io.sleep, .{ io, .fromSeconds(1), .awake });

    switch (try race.await()) {
        .done => |status| std.debug.print("{t}\n", .{try status}),
        .too_late => std.debug.print("No answer within a second.\n", .{}),
    }
}
