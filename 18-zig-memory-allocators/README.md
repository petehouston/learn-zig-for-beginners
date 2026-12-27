# Memory Allocators in Zig

The code for the post [Memory Allocators in Zig](https://blog.petehouston.com/posts/zig-memory-allocators). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Learn how stack and heap differ in Zig, ask an allocator for memory and free it, pick the right allocator, use arenas and find memory leaks.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/18-zig-memory-allocators
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Stack and heap

File: [`01-stack-and-heap.zig`](01-stack-and-heap.zig)

```bash
zig run 01-stack-and-heap.zig
```

Output:

```text
256 bytes on the stack
```

### Ask for memory and give it back, example 1

File: [`02-ask-for-memory-and-give-it-back.zig`](02-ask-for-memory-and-give-it-back.zig)

```bash
zig run 02-ask-for-memory-and-give-it-back.zig
```

Output:

```text
{ 0, 10, 20, 30, 40 }
```

### Ask for memory and give it back, example 2

File: [`03-ask-for-memory-and-give-it-back.zig`](03-ask-for-memory-and-give-it-back.zig)

```bash
zig run 03-ask-for-memory-and-give-it-back.zig
```

Output:

```text
12 Sea view { 1, 2, 3, 4 }
```

### Pass the allocator along

File: [`04-pass-the-allocator-along.zig`](04-pass-the-allocator-along.zig)

```bash
zig run 04-pass-the-allocator-along.zig
```

Output:

```text
MRB
```

### Find leaks and other mistakes, example 1

File: [`05-find-leaks-and-other-mistakes.zig`](05-find-leaks-and-other-mistakes.zig)

```bash
zig run 05-find-leaks-and-other-mistakes.zig
```

Output:

```text
100 bytes, and nobody frees them
error(SafeAllocator): leaked [addr: 7fc138037678, len: 100 (0x64) align: 1] allocated at: 
/home/petehouston/learn-zig-for-beginners/18-zig-memory-allocators/05-find-leaks-and-other-mistakes.zig:4:36: 0x11e89a4 in main (05-find-leaks-and-other-mistakes.zig)
    const lost = try init.gpa.alloc(u8, 100);
                                   ^
/usr/local/zig/lib/std/start.zig:827:30: 0x11e9408 in callMain (std.zig)
    return wrapMain(root.main(.{
                             ^
/usr/local/zig/lib/std/start.zig:248:5: 0x11e8911 in _start (std.zig)
    asm volatile (switch (native_arch) {
    ^
```

### Find leaks and other mistakes, example 2

File: [`06-find-leaks-and-other-mistakes-panic.zig`](06-find-leaks-and-other-mistakes-panic.zig)

```bash
zig run 06-find-leaks-and-other-mistakes-panic.zig
```

This one crashes on purpose:

```text
thread 4919 panic: double free of [addr: 7f63bb0f17c8, len: 16 (0x10) align: 1]
alloc: 
/home/petehouston/learn-zig-for-beginners/18-zig-memory-allocators/06-find-leaks-and-other-mistakes-panic.zig:5:31: 0x11e89da in main (06-find-leaks-and-other-mistakes-panic.zig)
    const data = try gpa.alloc(u8, 16);
                              ^
/usr/local/zig/lib/std/start.zig:827:30: 0x11e94a8 in callMain (std.zig)
```

### Find leaks and other mistakes, example 3

File: [`07-find-leaks-and-other-mistakes.zig`](07-find-leaks-and-other-mistakes.zig)

```bash
zig test 07-find-leaks-and-other-mistakes.zig
```

Output:

```text
1/1 07-find-leaks-and-other-mistakes.test.badge text...OK
[SafeAllocator] (err): leaked [addr: 7f939c052018, len: 7 (0x7) align: 1] allocated at: 
/usr/local/zig/lib/std/mem/Allocator.zig:512:27: 0x125505c in print__func_962 (std.zig)
    return aw.toOwnedSlice();
                          ^
/home/petehouston/learn-zig-for-beginners/18-zig-memory-allocators/07-find-leaks-and-other-mistakes.zig:4:21: 0x1254aa2 in makeBadge (07-find-leaks-and-other-mistakes.zig)
    return gpa.print("badge {d}", .{id});
                    ^
/home/petehouston/learn-zig-for-beginners/18-zig-memory-allocators/07-find-leaks-and-other-mistakes.zig:8:31: 0x1254df6 in test.badge text (07-find-leaks-and-other-mistakes.zig)
    const text = try makeBadge(std.testing.allocator, 7);
                              ^
All 1 tests passed.
1 errors were logged.
1 tests leaked memory.
```

### Arenas, example 1

File: [`08-arenas.zig`](08-arenas.zig)

```bash
zig run 08-arenas.zig
```

Output:

```text
line 1 | line 2 | line 3
```

### Arenas, example 2

File: [`09-arenas.zig`](09-arenas.zig)

```bash
zig run 09-arenas.zig
```

Output:

```text
<h1>/</h1>
<h1>/about</h1>
<h1>/contact</h1>
```

### Memory from a buffer

File: [`10-memory-from-a-buffer.zig`](10-memory-from-a-buffer.zig)

```bash
zig run 10-memory-from-a-buffer.zig
```

Output:

```text
got 40
OutOfMemory
got 60
```

### Which allocator to choose

File: [`11-which-allocator-to-choose.zig`](11-which-allocator-to-choose.zig)

```bash
zig run 11-which-allocator-to-choose.zig
```

Output:

```text
10
```

### Types that own memory

File: [`12-types-that-own-memory.zig`](12-types-that-own-memory.zig)

```bash
zig run 12-types-that-own-memory.zig
```

Output:

```text
......
..#...
```

### When memory runs out

File: [`13-when-memory-runs-out.zig`](13-when-memory-runs-out.zig)

```bash
zig test 13-when-memory-runs-out.zig
```

Output:

```text
1/1 13-when-memory-runs-out.test.no leak when memory runs out...OK
All 1 tests passed.
```

## Read the post

[Memory Allocators in Zig](https://blog.petehouston.com/posts/zig-memory-allocators) explains each example step by step.

- Previous: [Pointers in Zig](../17-zig-pointers)
- Next: [Lists and Hash Maps in Zig](../19-zig-lists-hash-maps)
- All posts: [Learn Zig for Beginners](../README.md)
