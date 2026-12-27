const std = @import("std");

const Dog = struct {
    fn legs(_: Dog) u32 {
        return 4;
    }
};
const Bird = struct {
    fn legs(_: Bird) u32 {
        return 2;
    }
};

const Animal = union(enum) {
    dog: Dog,
    bird: Bird,

    fn legs(self: Animal) u32 {
        return switch (self) {
            inline else => |animal| animal.legs(),
        };
    }
};

pub fn main() void {
    const zoo = [_]Animal{ .{ .dog = .{} }, .{ .bird = .{} }, .{ .bird = .{} } };
    var total: u32 = 0;
    for (zoo) |animal| total += animal.legs();
    std.debug.print("{d} legs\n", .{total});
}
