const std = @import("std");
const print = std.debug.print;

const Shelf = struct {
    slots: [5]?[]const u8 = @splat(null),

    const Iterator = struct {
        shelf: *const Shelf,
        index: usize = 0,

        const Item = struct { slot: usize, book: []const u8 };

        fn next(it: *Iterator) ?Item {
            while (it.index < it.shelf.slots.len) {
                const slot = it.index;
                it.index += 1;
                if (it.shelf.slots[slot]) |book| {
                    return .{ .slot = slot, .book = book };
                }
            }
            return null;
        }
    };

    fn iterator(shelf: *const Shelf) Iterator {
        return .{ .shelf = shelf };
    }
};

pub fn main() void {
    var shelf: Shelf = .{};
    shelf.slots[1] = "Maps";
    shelf.slots[4] = "Trees";

    var it = shelf.iterator();
    while (it.next()) |item| {
        print("{d}: {s}\n", .{ item.slot, item.book });
    }
}
