fn save() !void {
    return error.DiskFull;
}

pub fn main() !void {
    defer try save();
}
