const std = @import("std");

const width = 480;
const height = 270;
var pixels: [width * height * 4]u8 = undefined;

export fn getPixels() [*]u8 {
    return &pixels;
}

fn channel(value: f32) u8 {
    return @intFromFloat(std.math.clamp(value, 0, 1) * 255);
}

export fn draw(time: f32) void {
    for (0..height) |y| {
        for (0..width) |x| {
            const fx: f32 = @floatFromInt(x);
            const fy: f32 = @floatFromInt(y);
            const wave = @sin(fx / 40 + time) + @sin(fy / 25 - time) + @sin((fx + fy) / 60);
            const light = (wave + 3) / 6;

            const pixel = pixels[(y * width + x) * 4 ..][0..4];
            pixel[0] = channel(light * 1.1);
            pixel[1] = channel(light * light);
            pixel[2] = channel(0.9 - light * 0.5);
            pixel[3] = 255;
        }
    }
}
