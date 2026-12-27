const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const population = 8_100_000_000;
    const color = 0xff8800;
    const permissions = 0o755;
    const flags = 0b1010_0001;
    const letter = 'z';

    print("{d}\n{d}\n{d}\n{d}\n{d}\n", .{ population, color, permissions, flags, letter });

    const avogadro = 6.022e23;
    const small = 1.5e-3;
    print("{e}\n{d}\n", .{ avogadro, small });
}
