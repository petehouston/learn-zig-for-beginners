fn increase(value: *u32) void {
    value.* += 1;
}

pub fn main() void {
    const n: u32 = 5;
    increase(&n);
}
