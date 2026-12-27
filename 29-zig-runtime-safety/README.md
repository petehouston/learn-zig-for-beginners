# Runtime Safety in Zig

The code for the post [Runtime Safety in Zig](https://blog.petehouston.com/posts/zig-runtime-safety). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

See which mistakes Zig catches while a program runs, how to read a panic, what unreachable means, and how the four optimization modes differ.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/29-zig-runtime-safety
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### What a panic looks like

File: [`01-what-a-panic-looks-like.zig`](01-what-a-panic-looks-like.zig)

```bash
zig run 01-what-a-panic-looks-like.zig
```

This one crashes on purpose:

```text
Wed
thread 5917 panic: index out of bounds: index 7, len 7
/home/petehouston/learn-zig-for-beginners/29-zig-runtime-safety/01-what-a-panic-looks-like.zig:5:17: 0x11e98d3 in dayName (01-what-a-panic-looks-like.zig)
    return names[number];
                ^
/home/petehouston/learn-zig-for-beginners/29-zig-runtime-safety/01-what-a-panic-looks-like.zig:10:39: 0x11e95d5 in main (01-what-a-panic-looks-like.zig)
    std.debug.print("{s}\n", .{dayName(7)});
                                      ^
/usr/local/zig/lib/std/start.zig:788:64: 0x11e8edb in callMain (std.zig)
    if (fn_info.param_types.len == 0) return wrapMain(root.main());
                                                               ^
/usr/local/zig/lib/std/start.zig:248:5: 0x11e8911 in _start (std.zig)
    asm volatile (switch (native_arch) {
    ^
```

### What is checked, example 1

File: [`02-what-is-checked-panic.zig`](02-what-is-checked-panic.zig)

```bash
zig run 02-what-is-checked-panic.zig
```

This one crashes on purpose:

```text
100
190
thread 5952 panic: integer overflow
/home/petehouston/learn-zig-for-beginners/29-zig-runtime-safety/02-what-is-checked-panic.zig:7:15: 0x11e9616 in main (02-what-is-checked-panic.zig)
        total += deposit;
              ^
/usr/local/zig/lib/std/start.zig:788:64: 0x11e8edb in callMain (std.zig)
    if (fn_info.param_types.len == 0) return wrapMain(root.main());
                                                               ^
/usr/local/zig/lib/std/start.zig:248:5: 0x11e8911 in _start (std.zig)
    asm volatile (switch (native_arch) {
    ^
```

### What is checked, example 2

File: [`03-what-is-checked-error.zig`](03-what-is-checked-error.zig)

```bash
zig run 03-what-is-checked-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
03-what-is-checked-error.zig:3:26: error: index 2 outside array of length 2
    const third = scores[2];
                         ^
```

### What isn't checked

File: [`04-what-isnt-checked.zig`](04-what-isnt-checked.zig)

```bash
zig run 04-what-isnt-checked.zig
```

Output:

```text
2863311530 aaaaaaaa
```

### Say what can't happen, example 1

File: [`05-say-what-cant-happen-panic.zig`](05-say-what-cant-happen-panic.zig)

```bash
zig run 05-say-what-cant-happen-panic.zig
```

This one crashes on purpose:

```text
4
thread 6015 panic: reached unreachable code
/home/petehouston/learn-zig-for-beginners/29-zig-runtime-safety/05-say-what-cant-happen-panic.zig:9:17: 0x11e9881 in quarter (05-say-what-cant-happen-panic.zig)
        else => unreachable,
                ^
```

### Say what can't happen, example 2

File: [`06-say-what-cant-happen.zig`](06-say-what-cant-happen.zig)

```bash
zig run 06-say-what-cant-happen.zig
```

Output:

```text
8
```

### The four modes

File: [`07-oops.zig`](07-oops.zig)

```bash
zig build-exe 07-oops.zig -O safe
./07-oops 3
```

This one crashes on purpose:

```text
thread 17183 panic: index out of bounds: index 3, len 3
/home/petehouston/learn-zig-for-beginners/29-zig-runtime-safety/07-oops.zig:7:38: 0x1027bcc in main (07-oops)
```

### Which mode to ship

File: [`08-which-mode-to-ship.zig`](08-which-mode-to-ship.zig)

```bash
zig run 08-which-mode-to-ship.zig
```

Output:

```text
3072
```

### Behave differently by mode

File: [`09-behave-differently-by-mode.zig`](09-behave-differently-by-mode.zig)

```bash
zig run 09-behave-differently-by-mode.zig
```

Output:

```text
mode debug, careful true
```

### Your own panic message

File: [`10-your-own-panic-message.zig`](10-your-own-panic-message.zig)

```bash
zig run 10-your-own-panic-message.zig
```

Output:

```text
The program has a bug and must stop: integer overflow
```

## Read the post

[Runtime Safety in Zig](https://blog.petehouston.com/posts/zig-runtime-safety) explains each example step by step.

- Previous: [Vectors in Zig](../28-zig-vectors)
- Next: [How to Use the Zig Build System](../30-zig-build-system)
- All posts: [Learn Zig for Beginners](../README.md)
