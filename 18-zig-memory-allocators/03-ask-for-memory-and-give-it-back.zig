const std = @import("std");
const print = std.debug.print;

const Room = struct { number: u32, guests: u32 = 0 };

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;

    const room = try gpa.create(Room);
    defer gpa.destroy(room);
    room.* = .{ .number = 12 };

    const name = try gpa.dupe(u8, "sea view");
    defer gpa.free(name);
    name[0] = 'S';

    var list = try gpa.alloc(u32, 2);
    defer gpa.free(list);
    list[0] = 1;
    list[1] = 2;
    list = try gpa.realloc(list, 4);
    list[2] = 3;
    list[3] = 4;

    print("{d} {s} {any}\n", .{ room.number, name, list });
}
