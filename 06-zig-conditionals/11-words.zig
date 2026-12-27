const std = @import("std");

const State = enum { outside, inside };

fn countWords(text: []const u8) u32 {
    var words: u32 = 0;
    var i: usize = 0;

    state: switch (State.outside) {
        .outside => {
            if (i == text.len) break :state;
            if (text[i] == ' ') {
                i += 1;
                continue :state .outside;
            }
            words += 1;
            continue :state .inside;
        },
        .inside => {
            while (i < text.len and text[i] != ' ') i += 1;
            continue :state .outside;
        },
    }
    return words;
}

pub fn main() void {
    std.debug.print("{d}\n", .{countWords("  the quick  brown fox ")});
}
