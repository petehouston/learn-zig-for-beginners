extern "page" fn show(value: i32) void;

export fn countdown(start: i32) void {
    var n = start;
    while (n > 0) : (n -= 1) show(n);
}
