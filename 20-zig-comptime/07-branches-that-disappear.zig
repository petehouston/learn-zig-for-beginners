const std = @import("std");
const print = std.debug.print;

fn describe(value: anytype) void {
    const T = @TypeOf(value);
    if (T == bool) {
        print("a switch that is {s}\n", .{if (value) "on" else "off"});
    } else if (@typeInfo(T) == .int) {
        print("a whole number with {d} bits: {d}\n", .{ @typeInfo(T).int.bits, value });
    } else {
        print("something else: {s}\n", .{@typeName(T)});
    }
}

pub fn main() void {
    describe(true);
    describe(@as(u16, 99));
    describe(@as(f32, 0.5));
}
