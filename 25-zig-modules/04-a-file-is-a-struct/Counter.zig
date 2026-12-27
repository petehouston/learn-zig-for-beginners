const Counter = @This();

count: u32 = 0,
step: u32,

pub fn init(step: u32) Counter {
    return .{ .step = step };
}

pub fn next(self: *Counter) u32 {
    self.count += self.step;
    return self.count;
}
