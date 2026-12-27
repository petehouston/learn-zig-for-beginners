# Lists and Hash Maps in Zig

The code for the post [Lists and Hash Maps in Zig](https://blog.petehouston.com/posts/zig-lists-hash-maps). It belongs to the series [Learn Zig for Beginners](https://blog.petehouston.com/series/learn-zig-for-beginners) on [my blog](https://blog.petehouston.com).

Store growing data in Zig with ArrayList, look things up with hash maps and sets, and see when a queue, a priority queue or a linked list fits.

## Get the code

```bash
git clone https://github.com/petehouston/learn-zig-for-beginners.git
cd learn-zig-for-beginners/19-zig-lists-hash-maps
```

You need Zig 0.17.1. If you don't have it yet, see [How to Install Zig and Run Your First Program](https://blog.petehouston.com/posts/install-zig-first-program).

## Run the examples

### A list that grows

File: [`01-a-list-that-grows.zig`](01-a-list-that-grows.zig)

```bash
zig run 01-a-list-that-grows.zig
```

Output:

```text
4 tasks, first: buy paint
1. buy paint
2. clean brushes
3. paint wall
4. have a break
```

### Insert, remove and change

File: [`02-insert-remove-and-change.zig`](02-insert-remove-and-change.zig)

```bash
zig run 02-insert-remove-and-change.zig
```

Output:

```text
abcdef
abdef without c
fbde
popped e
d
Xbd
0
```

### Room for more

File: [`03-room-for-more.zig`](03-room-for-more.zig)

```bash
zig run 03-room-for-more.zig
```

Output:

```text
{ 0, 1, 4, 9, 16, 25, 36, 49 }
5 did not fit
{ 1, 2, 3, 4 }
```

### Hash maps

File: [`04-hash-maps.zig`](04-hash-maps.zig)

```bash
zig run 04-hash-maps.zig
```

Output:

```text
2 kinds
20
null
true
2
removed true, 1 left
```

### Count things, example 1

File: [`05-count-things.zig`](05-count-things.zig)

```bash
zig run 05-count-things.zig
```

Output:

```text
the 3
cat 1
and 2
dog 1
bird 1
```

### Count things, example 2

File: [`06-count-things.zig`](06-count-things.zig)

```bash
zig run 06-count-things.zig
```

Output:

```text
Ben 31
Cho 25
Ana 12
```

### The map doesn't copy your keys

File: [`07-the-map-doesnt-copy-your-keys.zig`](07-the-map-doesnt-copy-your-keys.zig)

```bash
zig run 07-the-map-doesnt-copy-your-keys.zig
```

Output:

```text
21 23
```

### Sets

File: [`08-sets.zig`](08-sets.zig)

```bash
zig run 08-sets.zig
```

Output:

```text
4 again
8 again
3 different ones
```

### Tables that never change

File: [`09-tables-that-never-change.zig`](09-tables-that-never-change.zig)

```bash
zig run 09-tables-that-never-change.zig
```

Output:

```text
text/css
unknown
```

### Queues, example 1

File: [`10-queues.zig`](10-queues.zig)

```bash
zig run 10-queues.zig
```

Output:

```text
Dr. Cho Ana Ben
```

### Queues, example 2

File: [`11-queues.zig`](11-queues.zig)

```bash
zig run 11-queues.zig
```

Output:

```text
2: call back
14: invoice
30: report
```

### Linked lists

File: [`12-linked-lists.zig`](12-linked-lists.zig)

```bash
zig run 12-linked-lists.zig
```

Output:

```text
Harbor
Lights
```

### Lists of structs by column

File: [`13-lists-of-structs-by-column.zig`](13-lists-of-structs-by-column.zig)

```bash
zig run 13-lists-of-structs-by-column.zig
```

Output:

```text
42.5 fir
```

## Read the post

[Lists and Hash Maps in Zig](https://blog.petehouston.com/posts/zig-lists-hash-maps) explains each example step by step.

- Previous: [Memory Allocators in Zig](../18-zig-memory-allocators)
- Next: [Comptime in Zig](../20-zig-comptime)
- All posts: [Learn Zig for Beginners](../README.md)
