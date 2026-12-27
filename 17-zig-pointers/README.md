# Pointers in Zig

The code for the post [Pointers in Zig](https://blog.petehouston.com/posts/zig-pointers). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Take an address and follow it in Zig, tell single-item from many-item pointers, and learn about const, alignment, volatile and C pointers.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/17-zig-pointers
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### Take an address and follow it, example 1

File: [`01-take-an-address-and-follow-it.zig`](01-take-an-address-and-follow-it.zig)

```bash
zig run 01-take-an-address-and-follow-it.zig
```

Output:

```text
26
26
```

### Take an address and follow it, example 2

File: [`02-take-an-address-and-follow-it.zig`](02-take-an-address-and-follow-it.zig)

```bash
zig run 02-take-an-address-and-follow-it.zig
```

Output:

```text
Mia has 1
```

### Pointers to constants, example 1

File: [`03-pointers-to-constants-error.zig`](03-pointers-to-constants-error.zig)

```bash
zig run 03-pointers-to-constants-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
03-pointers-to-constants-error.zig:2:10: error: cannot assign to constant
    value.* = 0;
    ~~~~~^~
```

### Pointers to constants, example 2

File: [`04-pointers-to-constants-error.zig`](04-pointers-to-constants-error.zig)

```bash
zig run 04-pointers-to-constants-error.zig
```

This one doesn't compile, on purpose. The error is:

```text
04-pointers-to-constants-error.zig:7:14: error: expected type '*u32', found '*const u32'
    increase(&n);
             ^~
04-pointers-to-constants-error.zig:7:14: note: cast discards const qualifier
```

### Pointers to many items

File: [`05-pointers-to-many-items.zig`](05-pointers-to-many-items.zig)

```bash
zig run 05-pointers-to-many-items.zig
```

Output:

```text
21 4
{ 21, 30 }
30
{ 10, 21 }
```

### Pointer arithmetic

File: [`06-pointer-arithmetic.zig`](06-pointer-arithmetic.zig)

```bash
zig run 06-pointer-arithmetic.zig
```

Output:

```text
c
2
a4 b3 c2 d1
```

### Pointers that may be missing

File: [`07-pointers-that-may-be-missing.zig`](07-pointers-that-may-be-missing.zig)

```bash
zig run 07-pointers-that-may-be-missing.zig
```

Output:

```text
16
```

### A pointer can outlive its value

File: [`08-a-pointer-can-outlive-its-value.zig`](08-a-pointer-can-outlive-its-value.zig)

```bash
zig run 08-a-pointer-can-outlive-its-value.zig
```

Output:

```text
moved: true
Mia
```

### Pointers to structs from the heap

File: [`09-pointers-to-structs-from-the-heap.zig`](09-pointers-to-structs-from-the-heap.zig)

```bash
zig run 09-pointers-to-structs-from-the-heap.zig
```

Output:

```text
lunch? true
```

### Alignment

File: [`10-alignment.zig`](10-alignment.zig)

```bash
zig run 10-alignment.zig
```

Output:

```text
1 4 8
*align(16) [64]u8
true
4 words, first byte 4
```

### Pointers for hardware

File: [`11-pointers-for-hardware.zig`](11-pointers-for-hardware.zig)

```bash
zig run 11-pointers-for-hardware.zig
```

Output:

```text
true
```

### C pointers

File: [`12-c-pointers.zig`](12-c-pointers.zig)

```bash
zig run 12-c-pointers.zig
```

Output:

```text
from C
null
```

## Read the post

[Pointers in Zig](https://blog.petehouston.com/posts/zig-pointers) explains each example step by step.

- Previous: [Type Conversion in Zig](../16-zig-type-conversion)
- Next: [Memory Allocators in Zig](../18-zig-memory-allocators)
- All posts: [Learn Zig for Beginners](../README.md)
