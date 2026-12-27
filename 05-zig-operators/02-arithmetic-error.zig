fn move(position: u32, step: i32) u32 {
    return position + step;
}

pub fn main() void {
    _ = move(10, -3);
}
