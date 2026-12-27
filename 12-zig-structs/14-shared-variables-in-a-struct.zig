const std = @import("std");
const print = std.debug.print;

const Ticket = struct {
    number: u32,

    var next: u32 = 1;

    fn draw() Ticket {
        defer next += 1;
        return .{ .number = next };
    }
};

pub fn main() void {
    const a = Ticket.draw();
    const b = Ticket.draw();
    print("{d} {d}\n", .{ a.number, b.number });
}
