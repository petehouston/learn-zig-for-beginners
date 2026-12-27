const std = @import("std");

const Message = struct { text: []const u8, read: bool = false };

fn newMessage(gpa: std.mem.Allocator, text: []const u8) !*Message {
    const message = try gpa.create(Message);
    message.* = .{ .text = text };
    return message;
}

pub fn main(init: std.process.Init) !void {
    const message = try newMessage(init.gpa, "lunch?");
    defer init.gpa.destroy(message);

    message.read = true;
    std.debug.print("{s} {}\n", .{ message.text, message.read });
}
