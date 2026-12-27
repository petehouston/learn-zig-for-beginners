const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const boxes: u32 = 29;
    const per_shelf: u32 = 6;

    print("sum        {d}\n", .{boxes + per_shelf});
    print("difference {d}\n", .{boxes - per_shelf});
    print("product    {d}\n", .{boxes * per_shelf});
    print("quotient   {d}\n", .{boxes / per_shelf});
    print("remainder  {d}\n", .{boxes % per_shelf});

    const temperature: i32 = 8;
    print("negated    {d}\n", .{-temperature});

    const half: f64 = 29.0 / 2.0;
    print("float      {d}\n", .{half});
}
