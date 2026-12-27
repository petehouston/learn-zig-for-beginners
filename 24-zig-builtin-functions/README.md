# Builtin Functions in Zig

The code for the post [Builtin Functions in Zig](https://blog.petehouston.com/posts/zig-builtin-functions). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Find the right Zig builtin for the job, grouped by use, from math, casts and type information to memory, pointers, atomics and compile errors.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/24-zig-builtin-functions
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Three things to know first

File: [`01-three-things-to-know-first.zig`](01-three-things-to-know-first.zig)

```bash
zig run 01-three-things-to-know-first.zig
```

Output:

```text
300 300
```

### Math, example 1

File: [`02-math.zig`](02-math.zig)

```bash
zig run 02-math.zig
```

Output:

```text
2 9
15
-3 -4
-1 1
3
2 3 3 2
1.612 0.516
13.464 1.379
```

### Math, example 2

File: [`03-math.zig`](03-math.zig)

```bash
zig run 03-math.zig
```

Output:

```text
44 1
100 0
```

### Count and move bits

File: [`04-count-and-move-bits.zig`](04-count-and-move-bits.zig)

```bash
zig run 04-count-and-move-bits.zig
```

Output:

```text
ones 3
zeros in front 2
zeros at the end 2
reversed 00110100
bytes swapped 44332211
```

### Ask about types, example 1

File: [`05-ask-about-types.zig`](05-ask-about-types.zig)

```bash
zig run 05-ask-about-types.zig
```

Output:

```text
f32
8 bytes, 3 bits
alignment 4
y starts at byte 4
false true
2 fields
```

### Ask about types, example 2

File: [`06-ask-about-types.zig`](06-ask-about-types.zig)

```bash
zig run 06-ask-about-types.zig
```

Output:

```text
u7
u12
```

### Work with memory

File: [`07-work-with-memory.zig`](07-work-with-memory.zig)

```bash
zig run 07-work-with-memory.zig
```

Output:

```text
-abc--
-aabc-
{ 7, 7, 7, 7 }
```

### Work with pointers

File: [`08-work-with-pointers.zig`](08-work-with-pointers.zig)

```bash
zig run 08-work-with-pointers.zig
```

Output:

```text
42
```

### Stop, warn and debug, example 1

File: [`09-stop-warn-and-debug-panic.zig`](09-stop-warn-and-debug-panic.zig)

```bash
zig run 09-stop-warn-and-debug-panic.zig
```

This one crashes on purpose:

```text
25
thread 5730 panic: percent of nothing
/home/petehouston/learn-zig-for-beginners/24-zig-builtin-functions/09-stop-warn-and-debug-panic.zig:4:21: 0x11e988b in percent (09-stop-warn-and-debug-panic.zig)
    if (whole == 0) @panic("percent of nothing");
                    ^
```

### Stop, warn and debug, example 2

File: [`10-stop-warn-and-debug.zig`](10-stop-warn-and-debug.zig)

```bash
zig run 10-stop-warn-and-debug.zig
```

Output:

```text
10-stop-warn-and-debug.zig:8 in main
```

### Hints for the optimizer

File: [`11-hints-for-the-optimizer.zig`](11-hints-for-the-optimizer.zig)

```bash
zig run 11-hints-for-the-optimizer.zig
```

Output:

```text
30
```

### Threads and C

File: [`12-threads-and-c.zig`](12-threads-and-c.zig)

```bash
zig run 12-threads-and-c.zig
```

Output:

```text
24
```

## Read the post

[Builtin Functions in Zig](https://blog.petehouston.com/posts/zig-builtin-functions) explains each example step by step.

- Previous: [Iterators in Zig](../23-zig-iterators)
- Next: [Modules in Zig](../25-zig-modules)
- All posts: [Learn Zig for Beginners](../README.md)
