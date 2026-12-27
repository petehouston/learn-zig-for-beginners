const std = @import("std");
const print = std.debug.print;

const Cat = struct {
    pub fn sound() []const u8 {
        return "meow";
    }
};
const Fish = struct {};

fn listen(comptime Animal: type) []const u8 {
    if (@hasDecl(Animal, "sound")) return Animal.sound();
    return "(silence)";
}

pub fn main() void {
    print("{s}\n", .{listen(Cat)});
    print("{s}\n", .{listen(Fish)});
}
