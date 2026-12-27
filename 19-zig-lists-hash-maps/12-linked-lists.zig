const std = @import("std");
const print = std.debug.print;

const Song = struct {
    title: []const u8,
    node: std.DoublyLinkedList.Node = .{},
};

pub fn main() void {
    var first: Song = .{ .title = "Rain" };
    var second: Song = .{ .title = "Harbor" };
    var third: Song = .{ .title = "Lights" };

    var playlist: std.DoublyLinkedList = .{};
    playlist.append(&first.node);
    playlist.append(&third.node);
    playlist.insertAfter(&first.node, &second.node);
    playlist.remove(&first.node);

    var current = playlist.first;
    while (current) |node| : (current = node.next) {
        const song: *Song = @fieldParentPtr("node", node);
        print("{s}\n", .{song.title});
    }
}
