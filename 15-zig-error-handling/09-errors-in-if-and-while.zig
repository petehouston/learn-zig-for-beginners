const std = @import("std");
const print = std.debug.print;

const Battery = struct {
    charge: u32 = 25,

    fn use(battery: *Battery) !u32 {
        if (battery.charge < 10) return error.BatteryEmpty;
        battery.charge -= 10;
        return battery.charge;
    }
};

pub fn main() void {
    var battery: Battery = .{};
    while (battery.use()) |left| {
        print("{d}% left\n", .{left});
    } else |err| {
        print("{t}\n", .{err});
    }
}
