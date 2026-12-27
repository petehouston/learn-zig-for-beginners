fn clamp(comptime T: type, value: T, low: T, high: T) T {
    if (value < low) return low;
    if (value > high) return high;
    return value;
}

pub fn main() void {
    _ = clamp([]const u8, "b", "a", "c");
}
