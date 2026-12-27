fn buffer(comptime size: usize) [size]u8 {
    return @splat(0);
}

pub fn main() void {
    var size: usize = 10;
    _ = &size;
    _ = buffer(size);
}
