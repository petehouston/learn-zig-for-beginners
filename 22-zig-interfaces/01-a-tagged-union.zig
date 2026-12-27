const std = @import("std");
const print = std.debug.print;

const Email = struct {
    address: []const u8,

    fn send(self: Email, text: []const u8) void {
        print("mail to {s}: {s}\n", .{ self.address, text });
    }
};

const Chat = struct {
    room: []const u8,

    fn send(self: Chat, text: []const u8) void {
        print("#{s}: {s}\n", .{ self.room, text });
    }
};

const Notifier = union(enum) {
    email: Email,
    chat: Chat,
    silent,

    fn send(self: Notifier, text: []const u8) void {
        switch (self) {
            .email => |email| email.send(text),
            .chat => |chat| chat.send(text),
            .silent => {},
        }
    }
};

pub fn main() void {
    const notifiers = [_]Notifier{
        .{ .email = .{ .address = "sam@example.com" } },
        .{ .chat = .{ .room = "ops" } },
        .silent,
    };
    for (notifiers) |notifier| notifier.send("backup done");
}
