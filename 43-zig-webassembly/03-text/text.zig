const std = @import("std");
const gpa = std.heap.wasm_allocator;

export fn alloc(len: usize) ?[*]u8 {
    const memory = gpa.alloc(u8, len) catch return null;
    return memory.ptr;
}

export fn free(pointer: [*]u8, len: usize) void {
    gpa.free(pointer[0..len]);
}

/// Changes the text in place, so that each word begins with a capital letter.
export fn capitalize(pointer: [*]u8, len: usize) void {
    var at_start = true;
    for (pointer[0..len]) |*char| {
        if (at_start) char.* = std.ascii.toUpper(char.*);
        at_start = char.* == ' ';
    }
}
