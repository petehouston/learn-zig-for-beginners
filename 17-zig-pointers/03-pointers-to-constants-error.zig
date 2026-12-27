fn reset(value: *const u32) void {
    value.* = 0;
}

pub fn main() void {
    var n: u32 = 5;
    reset(&n);
}
