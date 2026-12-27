# How to Format and Document Zig Code

The code for the post [How to Format and Document Zig Code](https://blog.petehouston.com/posts/format-document-zig-code). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Format Zig code with zig fmt, follow the naming rules, write doc comments that help, and turn them into a searchable website with one command.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/35-format-document-zig-code
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Format your code

File: [`messy.zig`](messy.zig)

```bash
zig fmt messy.zig
cat messy.zig
```

Output:

```text
messy.zig
const std = @import("std");
pub fn main() void {
    const prices = [_]u32{ 120, 80, 45 };
    var total: u32 = 0;
    for (prices) |p| {
        total += p;
    }
    if (total > 200) {
        std.debug.print("{d}\n", .{total});
    }
}
```

### Steer the line breaks

File: [`list.zig`](list.zig)

```bash
zig run list.zig
```

Output:

```text
3 ff8800 true
6
```

### Comments

File: [`Playlist.zig`](Playlist.zig)

```bash
zig test Playlist.zig
zig build-lib Playlist.zig -femit-docs -fno-emit-bin
ls docs
```

Output:

```text
1/1 Playlist.decltest.add...OK
All 1 tests passed.
index.html
main.js
main.wasm
sources.tar
```

## Read the post

[How to Format and Document Zig Code](https://blog.petehouston.com/posts/format-document-zig-code) explains each example step by step.

- Previous: [How to Debug a Zig Program](../34-debug-zig-program)
- Next: [How to Read User Input in Zig](../36-zig-read-user-input)
- All posts: [Learn Zig for Beginners](../README.md)
