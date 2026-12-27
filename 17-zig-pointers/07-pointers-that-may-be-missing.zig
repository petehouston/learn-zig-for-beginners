const std = @import("std");
const print = std.debug.print;

const Node = struct {
    value: u32,
    left: ?*Node = null,
    right: ?*Node = null,

    fn sum(node: *const Node) u32 {
        var total = node.value;
        if (node.left) |left| total += left.sum();
        if (node.right) |right| total += right.sum();
        return total;
    }
};

pub fn main() void {
    var a: Node = .{ .value = 1 };
    var b: Node = .{ .value = 2 };
    var root: Node = .{ .value = 10, .left = &a, .right = &b };
    b.value = 5;
    print("{d}\n", .{root.sum()});
}
