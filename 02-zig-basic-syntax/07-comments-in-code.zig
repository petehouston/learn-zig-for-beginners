//! A tiny price calculator.
//! Two slashes and an exclamation mark describe the whole file.

const std = @import("std");

/// Adds the sales tax and rounds down.
/// Three slashes describe the declaration that follows.
fn withTax(cents: u64) u64 {
    // Two slashes are for people who read the code.
    return cents * 108 / 100;
}

pub fn main() void {
    std.debug.print("{d}\n", .{withTax(1999)}); // a comment may follow code
}
