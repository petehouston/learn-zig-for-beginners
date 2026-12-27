fn sign(n: i32) i32 {
    if (n > 0) return 1;
    if (n < 0) return -1;
}

pub fn main() void {
    _ = sign(3);
}
