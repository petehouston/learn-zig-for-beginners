const std = @import("std");

pub fn main() void {
    const city = "Oslo";
    const n = 255;
    const pi = 3.14159265;

    std.debug.print("text      {s}\n", .{city});
    std.debug.print("decimal   {d}\n", .{n});
    std.debug.print("hex       {x} {X}\n", .{ n, n });
    std.debug.print("binary    {b}\n", .{n});
    std.debug.print("character {c}\n", .{'Z'});
    std.debug.print("rounded   {d:.2}\n", .{pi});
    std.debug.print("anything  {any}\n", .{[_]u8{ 1, 2, 3 }});
    std.debug.print("a brace   {{}}\n", .{});
}
