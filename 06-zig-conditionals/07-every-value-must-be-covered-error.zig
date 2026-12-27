const Status = enum { new, paid, shipped, returned };

fn label(status: Status) []const u8 {
    return switch (status) {
        .new => "waiting for payment",
        .paid => "packing",
        .shipped => "on its way",
    };
}

pub fn main() void {
    _ = label(.paid);
}
