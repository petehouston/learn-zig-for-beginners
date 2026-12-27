const std = @import("std");

pub fn toFahrenheit(celsius: f64) f64 {
    return celsius * 9 / 5 + 32;
}

export fn to_fahrenheit(celsius: f64) f64 {
    return toFahrenheit(celsius);
}

test toFahrenheit {
    try std.testing.expectEqual(212, toFahrenheit(100));
}
