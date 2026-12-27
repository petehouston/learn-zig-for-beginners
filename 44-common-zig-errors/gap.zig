const Light = enum { red, yellow, green };

fn canGo(light: Light) bool {
    return switch (light) {
        .green => true,
        .red => false,
    };
}

pub fn main() void {
    _ = canGo(.red);
}
