const math = @import("../math.zig");

pub fn area(radius: f64) f64 {
    return math.pi * math.square(radius);
}
