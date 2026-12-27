const std = @import("std");

/// Writes "aaab" as pairs of a count and a letter: 3, 'a', 1, 'b'.
fn compress(out: []u8, text: []const u8) []u8 {
    var len: usize = 0;
    var i: usize = 0;
    while (i < text.len) {
        var run: u8 = 1;
        while (i + run < text.len and text[i + run] == text[i] and run < 255) run += 1;
        out[len] = run;
        out[len + 1] = text[i];
        len += 2;
        i += run;
    }
    return out[0..len];
}

fn expand(out: []u8, data: []const u8) []u8 {
    var len: usize = 0;
    var i: usize = 0;
    while (i < data.len) : (i += 2) {
        @memset(out[len..][0..data[i]], data[i + 1]);
        len += data[i];
    }
    return out[0..len];
}

fn roundTrip(_: void, smith: *std.testing.Smith) !void {
    var input: [600]u8 = undefined;
    const text = input[0..smith.slice(&input)];

    var packed_buffer: [1200]u8 = undefined;
    var unpacked_buffer: [600]u8 = undefined;
    const data = compress(&packed_buffer, text);
    try std.testing.expectEqualSlices(u8, text, expand(&unpacked_buffer, data));
}

test "compress and expand" {
    try std.testing.fuzz({}, roundTrip, .{});
}
