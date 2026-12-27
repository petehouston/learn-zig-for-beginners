fn ticketPrice(age: u32, zone: u32) u32 {
    return if (age < 12) zone else zone * 2;
}

pub fn main() void {
    const zone: []const u8 = "3";
    _ = ticketPrice(30, zone);
}
