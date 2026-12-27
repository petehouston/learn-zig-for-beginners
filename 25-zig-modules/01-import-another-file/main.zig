const greeting = @import("greeting.zig");

pub fn main() void {
    greeting.hello("Mia");
    greeting.hello(greeting.default_name);
}
